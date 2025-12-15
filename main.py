from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from database import engine, Base
from models.product import DBProduct
from models.transaction import DBTransaction
from routes.products import router as products_router
from routes.transactions import router as transactions_router
from routes.tax_authority import router as tax_router

# Create all tables in the database
Base.metadata.create_all(bind=engine)  # FIXED: bind=engine NOT bins=engine

# Create the FastAPI application instance
app = FastAPI(
    title="Mpepo Kitchen POS API",
    description="Backend API for the Mpepo Kitchen Point-of-Sale System",
    version="1.0.0"
)

# Add CORS middleware for Flutter communication
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Allow all origins for development
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Include routers
app.include_router(products_router)
app.include_router(transactions_router)
app.include_router(tax_router)

# Root endpoint
@app.get("/")
def read_root():
    return {"message": "Welcome to Mpepo Kitchen POS API"}