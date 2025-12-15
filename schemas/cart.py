from pydantic import BaseModel, computed_field
from typing import List

class CartItem(BaseModel):
    product_id: int
    quantity: int
    price: float
    tax_rate: float
    
    @computed_field
    @property
    def subtotal(self) -> float:
        return round(self.price * self.quantity, 2)
    
    @computed_field
    @property
    def tax_amount(self) -> float:
        return round(self.subtotal * (self.tax_rate / 100), 2)
    
    @computed_field
    @property
    def total_with_tax(self) -> float:
        return round(self.subtotal + self.tax_amount, 2)

class Cart(BaseModel):
    items: List[CartItem]
    discount_percentage: float = 0.0
    
    @computed_field
    @property
    def subtotal(self) -> float:
        return round(sum(item.subtotal for item in self.items), 2)
    
    @computed_field
    @property
    def total_tax(self) -> float:
        return round(sum(item.tax_amount for item in self.items), 2)
    
    @computed_field
    @property
    def discount_amount(self) -> float:
        return round(self.subtotal * (self.discount_percentage / 100), 2)
    
    @computed_field
    @property
    def final_total(self) -> float:
        return round(self.subtotal + self.total_tax - self.discount_amount, 2)