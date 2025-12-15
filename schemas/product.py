from pydantic import BaseModel, computed_field

class ProductBase(BaseModel):
    name: str
    description: str = ""
    price: float
    category: str = ""
    tax_rate: float = 16.0

class ProductCreate(ProductBase):
    pass

class Product(ProductBase):
    id: int
    
    @computed_field
    @property
    def formatted_price(self) -> str:
        return f"Price: K{int(self.price)}"
    
    @computed_field
    @property
    def tax_amount(self) -> float:
        return round(self.price * (self.tax_rate / 100), 2)
    
    @computed_field
    @property
    def price_with_tax(self) -> float:
        return round(self.price + self.tax_amount, 2)