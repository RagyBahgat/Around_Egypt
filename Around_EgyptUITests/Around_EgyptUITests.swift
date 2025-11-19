//
//  Around_EgyptUITests.swift
//  Around_EgyptUITests
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import XCTest

final class Around_EgyptUITests: XCTestCase {

    var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
        
    }

    override func tearDownWithError() throws {
        app = nil
    }
    
    func testRecommendedScrollViewExists() throws {
        let app = XCUIApplication()
        app.activate()
        
        let horizontalRecommendeScrollView = app.scrollViews["recommendedScrollView"]
        XCTAssertTrue(horizontalRecommendeScrollView.waitForExistence(timeout: 10))
    }
    
    func testRecentScrollViewExists() throws {
        let app = XCUIApplication()
        app.activate()
        
        let recentScrollViewElementsQuery = app.images["recentScrollView"]
        XCTAssertTrue(recentScrollViewElementsQuery.waitForExistence(timeout: 10))
    }

    func testSearchTextFieldExists() throws {
        let app = XCUIApplication()
        app.activate()
        let textfield = app.textFields["searchTextField"]
        XCTAssertTrue(textfield.waitForExistence(timeout: 15))
    }
    
    func testSearchTextFieldTypeSuccessfull() throws {
        let app = XCUIApplication()
        app.activate()
        let textfield = app.textFields["searchTextField"]
        XCTAssertTrue(textfield.waitForExistence(timeout: 5))
                
        textfield.tap()
        
        app.keys["L"].tap()
        app.keys["o"].tap()
        app.keys["x"].tap()
        app.keys["u"].tap()
        app.keys["r"].tap()
        
        XCTAssertEqual(textfield.value as? String, "Loxur")
    }
}
