public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicOrganizationCostResultModel: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var amount: OpenAI.OrganizationCostAmountModel
        public var completionWindow: OpenAI.PublicOrganizationCostResultModel.CompletionWindow?
        public var apiSource: String?
        public var lineItem: String?
        public var listAmount: OpenAI.OrganizationCostAmountModel?
        public var model: String?
        public var tokenType: String?
        public var modelFamily: String?
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var quantity: Double?
        public var quantityUnit: OpenAI.OrganizationCostQuantityUnit?

        public init(
            object: String,
            amount: OpenAI.OrganizationCostAmountModel,
            completionWindow: OpenAI.PublicOrganizationCostResultModel.CompletionWindow? = nil,
            apiSource: String? = nil,
            lineItem: String? = nil,
            listAmount: OpenAI.OrganizationCostAmountModel? = nil,
            model: String? = nil,
            tokenType: String? = nil,
            modelFamily: String? = nil,
            projectId: String? = nil,
            userId: String? = nil,
            apiKeyId: String? = nil,
            quantity: Double? = nil,
            quantityUnit: OpenAI.OrganizationCostQuantityUnit? = nil
        ) {
            self.object = object
            self.amount = amount
            self.completionWindow = completionWindow
            self.apiSource = apiSource
            self.lineItem = lineItem
            self.listAmount = listAmount
            self.model = model
            self.tokenType = tokenType
            self.modelFamily = modelFamily
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.quantity = quantity
            self.quantityUnit = quantityUnit
        }
    }
}

extension OpenAI.PublicOrganizationCostResultModel {
    public enum CompletionWindow: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case _2H
        case _8H
        case unlabeled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "2h": ._2H
                case "8h": ._8H
                case "unlabeled": .unlabeled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case ._2H: "2h"
            case ._8H: "8h"
            case .unlabeled: "unlabeled"
            case .other(let value): value
            }
        }
    }
}
