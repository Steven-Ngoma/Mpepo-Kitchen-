from fastapi import APIRouter, HTTPException
from pydantic import BaseModel
from typing import List
import uuid
from datetime import datetime

router = APIRouter()

class InvoiceItem(BaseModel):
    description: str
    quantity: int
    unit_price: float
    tax_rate: float
    total_amount: float

class InvoiceSubmission(BaseModel):
    business_id: str = "MPK001"
    invoice_items: List[InvoiceItem]
    subtotal: float
    tax_amount: float
    total_amount: float
    customer_info: dict = {}

class TaxAuthorityResponse(BaseModel):
    success: bool
    invoice_number: str
    tax_reference: str
    status: str
    message: str
    timestamp: datetime

@router.post("/tax-authority/submit-invoice", response_model=TaxAuthorityResponse)
def submit_invoice_to_tax_authority(invoice: InvoiceSubmission):
    """
    Mock Tax Authority E-Invoicing Service
    Simulates submission to Zambian Revenue Authority (ZRA)
    """
    
    # Simulate validation
    if invoice.total_amount <= 0:
        raise HTTPException(status_code=400, detail="Invalid invoice amount")
    
    if not invoice.invoice_items:
        raise HTTPException(status_code=400, detail="Invoice must contain items")
    
    # Generate mock response
    invoice_number = f"ZRA{datetime.now().strftime('%Y%m%d')}{str(uuid.uuid4())[:8].upper()}"
    tax_reference = f"TAX{str(uuid.uuid4())[:12].upper()}"
    
    # Simulate 95% success rate
    import random
    success = random.random() > 0.05
    
    if success:
        return TaxAuthorityResponse(
            success=True,
            invoice_number=invoice_number,
            tax_reference=tax_reference,
            status="APPROVED",
            message="Invoice successfully submitted to Tax Authority",
            timestamp=datetime.now()
        )
    else:
        return TaxAuthorityResponse(
            success=False,
            invoice_number="",
            tax_reference="",
            status="REJECTED",
            message="Invoice rejected by Tax Authority - Please retry",
            timestamp=datetime.now()
        )

@router.get("/tax-authority/status/{tax_reference}")
def check_invoice_status(tax_reference: str):
    """Check the status of a submitted invoice"""
    return {
        "tax_reference": tax_reference,
        "status": "APPROVED",
        "last_updated": datetime.now(),
        "message": "Invoice is approved and recorded"
    }

@router.get("/tax-authority/health")
def tax_authority_health_check():
    """Health check for tax authority service"""
    return {
        "service": "Tax Authority Mock Service",
        "status": "operational",
        "timestamp": datetime.now(),
        "version": "1.0.0"
    }