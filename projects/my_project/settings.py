# Website names and labels for the WashWise project

SITE_NAME = "WashWise"
TAGLINE = "Manage customer vehicles, track wash history, and monitor revenue."
ICON = "car-front-fill"

YOUR_NAME = "Alexis Vigil"
COURSE = "CIS 4720"
GITHUB_URL = "https://github.com/vigilalexis18-sketch/washwise-capstone"

# Each row on the Browse page represents a vehicle
ITEM = "vehicle"
ITEMS = "vehicles"

# Browse page
BROWSE_TITLE = "Registered Vehicles"
BROWSE_INTRO = "View registered vehicles and their owners. Select a vehicle to see its details and wash history."

# Vehicle details and wash history
DETAIL_RELATED_TITLE = "Wash History"
DETAIL_RELATED_EMPTY = "No wash transactions have been recorded for this vehicle."

# Search page
SEARCH_HINT = "Search by make, model, license plate, or customer name"

# Report page
REPORT_TITLE = "Wash Performance by Vehicle Make"
REPORT_INTRO = "Compare wash volume and total revenue across different vehicle makes."

# Add page
ADD_TITLE = "Register a Vehicle"

# The registration form will be completed in Step 11
ADD_FORM = [
    {"name": "customer_id", "label": "Vehicle Owner",
     "type": "select", "options": "queries/add_customer_options.sql",
     "required": True},

    {"name": "make", "label": "Vehicle Make",
     "type": "text", "required": True},

    {"name": "model", "label": "Vehicle Model",
     "type": "text", "required": True},

    {"name": "model_year", "label": "Model Year",
     "type": "number", "required": True},

    {"name": "license_plate", "label": "License Plate",
     "type": "text", "required": True},
]