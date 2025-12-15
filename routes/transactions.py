from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from database import get_db
from models.transaction import DBTransaction
from schemas.transaction import Transaction, TransactionCreate
import json
import uuid
from datetime import datetime

router = APIRouter()

@router.post("/transactions/", response_model=dict)
def create_transaction(transaction: TransactionCreate, db: Session = Depends(get_db)):
    # Generate receipt number
    receipt_number = f"MPK{datetime.now().strftime('%Y%m%d')}{str(uuid.uuid4())[:6].upper()}"
    
    # Convert items to JSON
    items_json = json.dumps([item.dict() for item in transaction.items])
    
    # Create transaction record
    db_transaction = DBTransaction(
        receipt_number=receipt_number,
        subtotal=transaction.subtotal,
        tax_amount=transaction.tax_amount,
        discount_amount=transaction.discount_amount,
        total_amount=transaction.total_amount,
        items_json=items_json
    )
    
    db.add(db_transaction)
    db.commit()
    db.refresh(db_transaction)
    
    return {
        "success": True,
        "receipt_number": receipt_number,
        "transaction_id": db_transaction.id,
        "message": "Transaction completed successfully"
    }

@router.get("/transactions/", response_model=list[dict])
def get_transactions(skip: int = 0, limit: int = 100, db: Session = Depends(get_db)):
    transactions = db.query(DBTransaction).offset(skip).limit(limit).all()
    
    result = []
    for trans in transactions:
        items = json.loads(trans.items_json)
        result.append({
            "id": trans.id,
            "receipt_number": trans.receipt_number,
            "subtotal": trans.subtotal,
            "tax_amount": trans.tax_amount,
            "discount_amount": trans.discount_amount,
            "total_amount": trans.total_amount,
            "items": items,
            "created_at": trans.created_at,
            "status": trans.status
        })
    
    return result

@router.get("/transactions/{transaction_id}")
def get_transaction(transaction_id: int, db: Session = Depends(get_db)):
    transaction = db.query(DBTransaction).filter(DBTransaction.id == transaction_id).first()
    if not transaction:
        raise HTTPException(status_code=404, detail="Transaction not found")
    
    items = json.loads(transaction.items_json)
    return {
        "id": transaction.id,
        "receipt_number": transaction.receipt_number,
        "subtotal": transaction.subtotal,
        "tax_amount": transaction.tax_amount,
        "discount_amount": transaction.discount_amount,
        "total_amount": transaction.total_amount,
        "items": items,
        "created_at": transaction.created_at,
        "status": transaction.status
    }

@router.get("/reports/daily-sales")
def get_daily_sales(date: str = None, db: Session = Depends(get_db)):
    # If no date provided, use today
    if not date:
        date = datetime.now().strftime('%Y-%m-%d')
    
    # Query transactions for the specific date
    transactions = db.query(DBTransaction).filter(
        DBTransaction.created_at >= f"{date} 00:00:00",
        DBTransaction.created_at <= f"{date} 23:59:59"
    ).all()
    
    total_sales = sum(t.total_amount for t in transactions)
    total_tax = sum(t.tax_amount for t in transactions)
    total_discount = sum(t.discount_amount for t in transactions)
    
    return {
        "date": date,
        "total_transactions": len(transactions),
        "total_sales": total_sales,
        "total_tax": total_tax,
        "total_discount": total_discount,
        "transactions": [
            {
                "receipt_number": t.receipt_number,
                "total": t.total_amount,
                "time": t.created_at.strftime('%H:%M:%S')
            } for t in transactions
        ]
    }