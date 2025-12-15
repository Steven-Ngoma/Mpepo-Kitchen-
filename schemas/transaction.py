from pydantic import BaseModel
from datetime import datetime
from typing import List, Optional

class TransactionItem(BaseModel):
    product_id: int
    product_name: str
    quantity: int
    unit_price: float
    tax_rate: float
    total_price: float

class TransactionCreate(BaseModel):
    items: List[TransactionItem]
    subtotal: float
    tax_amount: float
    discount_amount: float = 0.0
    total_amount: float

class Transaction(BaseModel):
    id: int
    receipt_number: str
    subtotal: float
    tax_amount: float
    discount_amount: float
    total_amount: float
    items: List[TransactionItem]
    created_at: datetime
    status: str

    class Config:
        from_attributes = True