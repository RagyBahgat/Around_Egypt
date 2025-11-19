//
//  LikeStateManagerTests.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//

import XCTest
@testable import Around_Egypt

final class LikeStateManagerTests: XCTestCase {
    
    var sut: LikeStateManager!
    var userDefaults: UserDefaults!
    
    override func setUp() {
        super.setUp()
        userDefaults = UserDefaults(suiteName: "LikeStateManagerTests")!
        userDefaults.removePersistentDomain(forName: "LikeStateManagerTests")
        
        sut = LikeStateManager()
    }
    
    override func tearDown() {
        userDefaults.removePersistentDomain(forName: "LikeStateManagerTests")
        userDefaults = nil
        sut = nil
        super.tearDown()
    }
    
    func testMarkAsLikedAddsNewExperienceId() {
        sut.markAsLiked(id: "exp1")
        
        XCTAssertTrue(sut.isLiked(id: "exp1"))
    }
    
    func testMarkAsLikedAddsMultipleExperienceIds() {
        sut.markAsLiked(id: "exp1")
        sut.markAsLiked(id: "exp2")
        sut.markAsLiked(id: "exp3")
        
        XCTAssertTrue(sut.isLiked(id: "exp1"))
        XCTAssertTrue(sut.isLiked(id: "exp2"))
        XCTAssertTrue(sut.isLiked(id: "exp3"))
    }
    
    func testMarkAsLikedDoesNotAddDuplicateIds() {
        sut.markAsLiked(id: "exp1")
        sut.markAsLiked(id: "exp1")
        
        XCTAssertTrue(sut.isLiked(id: "exp1"))
    }
    
    func testIsLikedReturnsFalseForNonExistentId() {
        XCTAssertFalse(sut.isLiked(id: "nonexistent"))
    }
    
    func testIsLikedReturnsTrueForExistingId() {
        sut.markAsLiked(id: "exp1")
        
        XCTAssertTrue(sut.isLiked(id: "exp1"))
    }
    
    func testIsLikedReturnsFalseAfterClearingDefaults() {
        sut.markAsLiked(id: "exp1")
        
        UserDefaults.standard.removeObject(forKey: "likedExperiences")
        
        XCTAssertFalse(sut.isLiked(id: "exp1"))
    }
    
    func testLikedStatePersistsAcrossInstances() {
        sut.markAsLiked(id: "exp1")
        sut.markAsLiked(id: "exp2")
        
        let newManager = LikeStateManager()
        
        XCTAssertTrue(newManager.isLiked(id: "exp1"))
        XCTAssertTrue(newManager.isLiked(id: "exp2"))
    }

    func testMarkAsLikedWithEmptyString() {
        sut.markAsLiked(id: "")
        
        XCTAssertTrue(sut.isLiked(id: ""))
    }
    
    func testMarkAsLikedWithSpecialCharacters() {
        let specialId = "exp@123!#$%"
        sut.markAsLiked(id: specialId)
        
        XCTAssertTrue(sut.isLiked(id: specialId))
    }
}
