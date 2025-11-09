// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.0 <0.9.0;

contract MarksManagmtSys {
    struct StudentStruct {
        uint ID;
        string fName;
        string lName;
        uint marks;
    }

    address public owner;
    uint public stdCount;
    mapping(uint => StudentStruct) private stdRecords;
    mapping(uint => bool) private exists; // explicit existence check

    event RecordAdded(uint ID, string fName, string lName, uint marks);

    modifier onlyOwner() {
        require(msg.sender == owner, "Access denied: Only owner");
        _;
    }

    constructor() {
        owner = msg.sender;
        stdCount = 0;
    }

    function addNewRecord(
        uint _ID,
        string memory _fName,
        string memory _lName,
        uint _marks
    ) public onlyOwner {
        require(_ID != 0, "ID cannot be 0");
        require(_marks <= 100, "Marks must be between 0 and 100");
        require(!exists[_ID], "Student ID already exists");

        stdRecords[_ID] = StudentStruct(_ID, _fName, _lName, _marks);
        exists[_ID] = true;
        stdCount += 1;

        emit RecordAdded(_ID, _fName, _lName, _marks);
    }

    // Return individual fields (more portable than returning a struct)
    function getRecord(uint _ID) public view returns (uint, string memory, string memory, uint) {
        require(exists[_ID], "Record not found");
        StudentStruct storage s = stdRecords[_ID];
        return (s.ID, s.fName, s.lName, s.marks);
    }

    function getTotalStudents() public view returns (uint) {
        return stdCount;
    }

    // fallback: non-payable and reverts on unknown calls
    fallback() external {
        revert("Function does not exist");
    }

    // receive: reject plain ETH transfers
    receive() external payable {
        revert("This contract does not accept Ether");
    }
}

//  ex - 1, "shiv","nagar",77

