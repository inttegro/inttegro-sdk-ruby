# frozen_string_literal: true
# typed: strict

require "sorbet-runtime"

module Inttegro
  # Typed values returned by coupon, discount, and promotion operations.
  module Offer
    class Profile < T::Struct
      const :name, String
      const :about, T.nilable(String), default: nil
    end

    class CouponPercentOff < T::Struct
      const :percentage, String
    end

    class CouponAmountOff < T::Struct
      const :amount, Inttegro::Money::Amount
    end

    class CouponBenefit < T::Struct
      const :type, String
      const :percent_off, T.nilable(CouponPercentOff), default: nil
      const :amount_off, T.nilable(CouponAmountOff), default: nil
    end

    class Duration < T::Struct
      const :value, Integer
      const :unit, String
    end

    class PromoDefaults < T::Struct
      const :duration, Duration
    end

    class Coupon < T::Struct
      const :id, String
      const :code, String
      const :profile, Profile
      const :active, T::Boolean
      const :benefits, T::Array[CouponBenefit]
      const :promo_defaults, PromoDefaults
      const :created_at, Time
      const :reference, T.nilable(String), default: nil
      const :custom_data, T.nilable(T::Hash[String, String]), default: nil
      const :updated_at, T.nilable(Time), default: nil
      const :archived_at, T.nilable(Time), default: nil
    end

    class CouponPage < T::Struct
      const :number, Integer
      const :size, Integer
      const :coupons, T::Array[Coupon]
    end

    class DiscountMinimumOrderAmount < T::Struct
      const :amount, Inttegro::Money::Amount
    end

    class DiscountCondition < T::Struct
      const :type, String
      const :minimum_order_amount, T.nilable(DiscountMinimumOrderAmount), default: nil
    end

    class DiscountTypeSelector < T::Struct
      const :type, String
    end

    class DiscountIDs < T::Struct
      const :ids, T::Array[String]
    end

    class DiscountAppliesTo < T::Struct
      const :type, String
      const :line_item_type, T.nilable(DiscountTypeSelector), default: nil
      const :product_type, T.nilable(DiscountTypeSelector), default: nil
      const :product, T.nilable(DiscountIDs), default: nil
      const :bundle, T.nilable(DiscountIDs), default: nil
    end

    class DiscountPercentOff < T::Struct
      const :percentage, String
      const :maximum_amount, T.nilable(Inttegro::Money::Amount), default: nil
    end

    class DiscountAmountOff < T::Struct
      const :amount, Inttegro::Money::Amount
      const :application, String
    end

    class DiscountBenefit < T::Struct
      const :type, String
      const :percent_off, T.nilable(DiscountPercentOff), default: nil
      const :amount_off, T.nilable(DiscountAmountOff), default: nil
    end

    class Discount < T::Struct
      const :id, String
      const :profile, Profile
      const :conditions, T::Array[DiscountCondition]
      const :applies_to, T::Array[DiscountAppliesTo]
      const :benefit, DiscountBenefit
      const :active, T::Boolean
      const :created_at, Time
      const :reference, T.nilable(String), default: nil
      const :custom_data, T.nilable(T::Hash[String, String]), default: nil
      const :updated_at, T.nilable(Time), default: nil
      const :archived_at, T.nilable(Time), default: nil
    end

    class DiscountPage < T::Struct
      const :number, Integer
      const :size, Integer
      const :discounts, T::Array[Discount]
    end

    class PromotionTarget < T::Struct
      const :id, String
    end

    class PromotionSchedule < T::Struct
      const :starts_at, Time
      const :ends_at, Time
      const :visibility, String
    end

    class PromotionActivation < T::Struct
      const :mode, String
    end

    class PromotionScheduleAdjustment < T::Struct
      const :id, String
      const :previous_ends_at, Time
      const :ends_at, Time
      const :direction, String
      const :created_at, Time
      const :reason, T.nilable(String), default: nil
    end

    class Promotion < T::Struct
      const :id, String
      const :type, String
      const :profile, Profile
      const :schedule, PromotionSchedule
      const :activation, PromotionActivation
      const :priority, Integer
      const :status, String
      const :created_at, Time
      const :coupon, T.nilable(PromotionTarget), default: nil
      const :discount, T.nilable(PromotionTarget), default: nil
      const :custom_data, T.nilable(T::Hash[String, String]), default: nil
      const :updated_at, T.nilable(Time), default: nil
      const :first_activated_at, T.nilable(Time), default: nil
      const :activated_at, T.nilable(Time), default: nil
      const :deactivated_at, T.nilable(Time), default: nil
      const :schedule_adjustments, T.nilable(T::Array[PromotionScheduleAdjustment]), default: nil
      const :archived_at, T.nilable(Time), default: nil
    end

    class PromotionPage < T::Struct
      const :number, Integer
      const :size, Integer
      const :promos, T::Array[Promotion]
      const :coupons, T::Array[Coupon]
      const :discounts, T::Array[Discount]
    end
  end
end
