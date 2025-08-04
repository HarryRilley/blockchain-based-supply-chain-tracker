from web3 import Web3
from fastapi import FastAPI
from pydantic import BaseModel
import json

app = FastAPI()
w3 = Web3(Web3.HTTPProvider("http://127.0.0.1:8545"))

with open("contracts/SupplyChainABI.json") as f:
    abi = json.load(f)

contract_address = "0xYourDeployedContractAddressHere"
contract = w3.eth.contract(address=contract_address, abi=abi)

class Item(BaseModel):
    name: str
    origin: str
    docHash: str

@app.post("/add-item/")
def add_item(item: Item):
    tx_hash = contract.functions.addItem(item.name, item.origin, item.docHash).transact({'from': w3.eth.accounts[0]})
    receipt = w3.eth.wait_for_transaction_receipt(tx_hash)
    return {"status": "Item added", "tx": receipt.transactionHash.hex()}
