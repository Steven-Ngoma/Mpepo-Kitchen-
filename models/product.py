from sqlalchemy import Column, Integer, String, Float
from database import Base

class DBProduct(Base):
    __tablename__ = "products"
    id = Column(Integer, primary_key=True, index=True)
    name = Column(String, index=True, nullable=False)
    description = Column(String, default="")
    price = Column(Float, nullable=False)
    category = Column(String, index=True)
    tax_rate = Column(Float, default=16.0)  # Default VAT rate for Zambia
    

    