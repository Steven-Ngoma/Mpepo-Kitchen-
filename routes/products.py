from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from database import get_db
from crud.product_crud import get_products, create_product
from schemas.product import Product, ProductCreate
from schemas.cart import Cart

router = APIRouter()

@router.get("/products/", response_model=list[Product])
def read_products(skip: int = 0, limit: int = 100, db: Session = Depends(get_db)):
    return get_products(db, skip=skip, limit=limit)

@router.post("/products/", response_model=Product)
def create_new_product(product: ProductCreate, db: Session = Depends(get_db)):
    return create_product(db=db, product=product)

@router.post("/cart/calculate")
def calculate_cart_total(cart: Cart):
    return {
        "subtotal": cart.subtotal,
        "total_tax": cart.total_tax,
        "discount_amount": cart.discount_amount,
        "final_total": cart.final_total,
        "items": cart.items
    }