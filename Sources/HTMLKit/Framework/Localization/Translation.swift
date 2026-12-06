/// A type that represents the translation within the translation table.
internal struct Translation: Sendable {
    
    /// The plural cases of the translation.
    private var cases: [PluralCategory: String]
    
    /// The comment describing the context.
    internal let comment: String?
    
    /// Creates a translation.
    /// 
    /// - Parameters:
    ///   - value: The value for the translation.
    ///   - comment: The comment for some context.
    internal init(default value: String, comment: String? = nil) {
        
        self.cases = [.other: value]
        self.comment = comment
    }
    
    /// Appends a new plural category.
    /// 
    /// - Parameters:
    ///   - value: The value to append.
    ///   - category: The category the value is for.
    internal mutating func append(_ value: String?, for category: PluralCategory) {
        
        if let value = value {
            self.cases[category] = value
        }
    }
    
    /// Retrieves the value for the category.
    /// 
    /// - Parameter key: The category to look for.
    /// 
    /// - Returns: The value
    internal func retrieve(for key: PluralCategory) -> String {
        return cases[key] ?? cases[.other]!
    }
}
