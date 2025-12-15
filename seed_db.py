from database import SessionLocal, engine
from models.product import DBProduct
from models.transaction import DBTransaction

# Create tables first
DBProduct.metadata.create_all(bind=engine)
DBTransaction.metadata.create_all(bind=engine)

db = SessionLocal()

# Check if products already exist
if db.query(DBProduct).count() == 0:
    sample_products = [
        DBProduct(name="Yallelo Fish", description="Fresh fish with Nshima", price=65.0, category="Main", tax_rate=16.0),
        DBProduct(name="Chicken Stew", description="Coconut chicken stew", price=45.0, category="Main", tax_rate=16.0),
        DBProduct(name="Coca-Cola", description="500ml Bottle mix fries", price=67.0, category="Drink", tax_rate=16.0),
    ]
    
    db.add_all(sample_products)
    db.commit()
    print("Sample products added to the database!")
else:
    # Add Yallelo Fish if it doesn't exist
    if not db.query(DBProduct).filter(DBProduct.name == "Yallelo Fish").first():
        yallelo_fish = DBProduct(name="Yallelo Fish", description="Fresh fish with Nshima", price=450.0, category="Main", tax_rate=16.0)
        db.add(yallelo_fish)
        db.commit()
        print("Yallelo Fish added to the database!")
    else:
        print("All products already exist in the database.")

db.close()
