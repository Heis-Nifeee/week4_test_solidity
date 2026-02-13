// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract StudentRegistry {
    struct Student {
        string name;
        uint256 age;
        bool present;
    }

    Student[] public students;

    
    event StudentAdded(uint256 indexed id, string name);
    event AttendanceUpdated(uint256 indexed id, bool present);

    function addStudent(string memory _name, uint256 _age) public {
        students.push(Student(_name, _age, false));
        emit StudentAdded(students.length - 1, _name);
    }

    function updateAttendance(uint256 _id, bool _present) public {
        students[_id].present = _present;
        emit AttendanceUpdated(_id, _present);
    }
}