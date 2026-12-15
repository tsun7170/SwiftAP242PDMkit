//
//  PropertyDefinition.swift
//  
//
//  Created by Yoshida on 2021/08/22.
//  Copyright © 2021 Tsutomu Yoshida, Minokamo, Japan. All rights reserved.
//

import Foundation
public import SwiftSDAIcore
public import SwiftSDAIapPDM



/// obtains properties associated with a given product definition (3.1.1)
/// - Parameter productDefinition: product definition
/// - Returns: all associated properties
/// 
/// # Reference
/// 3.1.1 Properties Associated with Product Data;
/// 
/// Usage Guide for the STEP PDM Schema V1.2;
/// Release 4.3, Jan. 2002;
/// PDM Implementor Forum
///
public func properties(
	of productDefinition: apPDM.ePRODUCT_DEFINITION.PRef?
) -> Set<apPDM.ePROPERTY_DEFINITION.PRef>
{
	let usedin = SDAI.USEDIN(
		T: productDefinition, 
		ROLE: \apPDM.ePROPERTY_DEFINITION.DEFINITION) 
	return Set(usedin)
}


/// obtains properties associated with a given document file (9)
/// - Parameter documentFile: document file
/// - Returns: all associated properties
/// 
/// # Reference
/// 9 Document and File Properties;
/// 
/// Usage Guide for the STEP PDM Schema V1.2;
/// Release 4.3, Jan. 2002;
/// PDM Implementor Forum
///
public func properties(
	of documentFile: apPDM.eDOCUMENT_FILE.PRef?
) -> Set<apPDM.ePROPERTY_DEFINITION.PRef>
{
	let usedin = SDAI.USEDIN(
		T: documentFile, 
		ROLE: \apPDM.ePROPERTY_DEFINITION.DEFINITION) 
	return Set(usedin)
}


/// obtains the representation associated with a given property (3.1.1.2)
/// - Parameter propertyDefinition: property
/// - Throws: multiplePropertyRepresentations
/// - Returns: associated representation
/// 
/// # Reference
/// 3.1.1.2 property_definition_representation;
/// 
/// Usage Guide for the STEP PDM Schema V1.2;
/// Release 4.3, Jan. 2002;
/// PDM Implementor Forum
///
public func representation(
	of propertyDefinition: apPDM.ePROPERTY_DEFINITION.PRef?
) throws -> apPDM.eREPRESENTATION.PRef?
{
	let usedin = Set(SDAI.USEDIN(
		T: propertyDefinition, 
		ROLE: \apPDM.ePROPERTY_DEFINITION_REPRESENTATION.DEFINITION) )
	guard usedin.count <= 1 else {
		throw PDMkitError.multiplePropertyRepresentations(usedin)
	}
	let rep = usedin.first?.USED_REPRESENTATION
	return rep
}


/// obtains the context of interpretation for the values of a given representation (3.1.1.3)
/// - Parameter representation: representation
/// - Returns: context information
/// 
/// # Reference
/// 3.1.1.3 representation;
/// 
/// Usage Guide for the STEP PDM Schema V1.2;
/// Release 4.3, Jan. 2002;
/// PDM Implementor Forum
///
public func context(
	of representation: apPDM.eREPRESENTATION.PRef
) -> apPDM.eREPRESENTATION_CONTEXT.PRef
{
	let context = representation.CONTEXT_OF_ITEMS
	return SDAI.UNWRAP(context)
}


/// obtains the values in a given representation (3.1.1.3)(9.1.3)
/// - Parameter representation: representation
/// - Returns: values of a representation
/// 
/// # Reference
/// 3.1.1.3 representation;
/// 9.1.3 representation;
/// 
/// Usage Guide for the STEP PDM Schema V1.2;
/// Release 4.3, Jan. 2002;
/// PDM Implementor Forum
///
public func values(
	of representation: apPDM.eREPRESENTATION.PRef
) -> Set<apPDM.eREPRESENTATION_ITEM.PRef>
{
	let vals = representation.ITEMS
	return SDAI.UNWRAP(vals).asSwiftType
}

