// 서비스별 메서드(자동 생성, 직접 고치지 않는다).

extension ApickClient {
    /// POST /rest/biz_detail
    public func businessDetails(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("businessDetails", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/venture_biz_info
    public func ventureBusiness(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("ventureBusiness", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/ecommerce_registration
    public func ecommerceRegistration(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("ecommerceRegistration", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/parcel_tracking
    public func trackParcel(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("trackParcel", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/parcel_tracking_auto
    public func trackParcelAuto(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("trackParcelAuto", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/check_email_valid
    public func validateEmail(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("validateEmail", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/check_phone_valid
    public func validatePhone(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("validatePhone", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/holiday_info
    public func holidays(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("holidays", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/search_juso
    public func searchAddress(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("searchAddress", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/vehicle_model_info
    public func vehicleModelInfo(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("vehicleModelInfo", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/vehicle_catalog
    public func vehicleCatalog(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("vehicleCatalog", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/ocr
    public func ocr(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("ocr", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/business_doc_ocr
    public func readBusinessDocument(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("readBusinessDocument", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/face_similarity
    public func faceSimilarity(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("faceSimilarity", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/hide_rrn
    public func maskResidentNumber(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickBinary {
        try await callBinary("maskResidentNumber", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/identity_document_residence_card
    public func maskResidenceCard(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("maskResidenceCard", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/identity_document_passport
    public func maskPassport(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("maskPassport", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/identity_document_id_card
    public func maskIdCard(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("maskIdCard", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/identity_document_driver_license
    public func maskDriverLicense(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("maskDriverLicense", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/nslookup
    public func dnsLookup(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("dnsLookup", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/location
    public func geolocate(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("geolocate", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/whois
    public func whois(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("whois", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/google_search
    public func googleSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("googleSearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/google_image_search
    public func googleImageSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("googleImageSearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/google_news_search
    public func googleNewsSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("googleNewsSearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/google_shopping_search
    public func googleShoppingSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("googleShoppingSearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/google_maps_search
    public func googleMapsSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("googleMapsSearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/google_rank_check
    public func googleRankCheck(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("googleRankCheck", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/instagram_profile
    public func instagramProfile(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("instagramProfile", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/instagram_post
    public func instagramPost(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("instagramPost", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/tiktok_profile
    public func tiktokProfile(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("tiktokProfile", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/amazon_product
    public func amazonProduct(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("amazonProduct", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/x_profile
    public func xProfile(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("xProfile", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/x_post
    public func xPost(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("xPost", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/coupang_product
    public func coupangProduct(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("coupangProduct", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/naver_shopping_product
    public func naverShoppingProduct(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("naverShoppingProduct", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/linkedin_profile
    public func linkedinProfile(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("linkedinProfile", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/linkedin_company
    public func linkedinCompany(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("linkedinCompany", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/linkedin_job
    public func linkedinJob(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("linkedinJob", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/court_auction
    public func courtAuction(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("courtAuction", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/court_auction_search
    public func courtAuctionSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("courtAuctionSearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/court_auction_changes
    public func courtAuctionChanges(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("courtAuctionChanges", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/court_auction_photos
    public func courtAuctionPhotos(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("courtAuctionPhotos", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/court_auction_docs
    public func courtAuctionDocs(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("courtAuctionDocs", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/court_auction_docs/status
    public func courtAuctionDocsStatus(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("courtAuctionDocsStatus", params, idempotencyKey: idempotencyKey)
    }

    /// GET /rest/court_auction_jobs
    public func courtAuctionJob(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("courtAuctionJob", params, idempotencyKey: idempotencyKey)
    }

    /// GET /rest/court_auction_jobs
    public func courtAuctionJobFile(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickBinary {
        try await callBinary("courtAuctionJobFile", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/bid_notice
    public func bidNotice(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("bidNotice", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/bid_award
    public func bidAward(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("bidAward", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/dart_disclosure
    public func dartDisclosure(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("dartDisclosure", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/dart_company
    public func dartCompany(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("dartCompany", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/dart_financials
    public func dartFinancials(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("dartFinancials", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/rtms_trade
    public func rtmsTrade(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("rtmsTrade", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/rtms_rent
    public func rtmsRent(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("rtmsRent", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/registry_doc_verify
    public func registryDocVerify(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("registryDocVerify", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/corp_finance
    public func corpFinance(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("corpFinance", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/bldrgst
    public func buildingRegister(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("buildingRegister", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/app_reviews
    public func appReviews(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("appReviews", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/vehicle_emission
    public func vehicleEmission(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("vehicleEmission", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/exchange_rate
    public func exchangeRate(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("exchangeRate", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/vehicle_recall
    public func vehicleRecall(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("vehicleRecall", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/hipass_unpaid
    public func hipassUnpaid(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("hipassUnpaid", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/vehicle_tax_calc
    public func vehicleTaxCalc(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("vehicleTaxCalc", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/geo_standardize
    public func geoStandardize(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("geoStandardize", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/geo_batch_geocode
    public func geoBatchGeocode(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("geoBatchGeocode", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/geo_reverse
    public func geoReverse(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("geoReverse", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/geo_address_search
    public func geoAddressSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("geoAddressSearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/geo_place_search
    public func geoPlaceSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("geoPlaceSearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/geo_admin_code
    public func geoAdminCode(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("geoAdminCode", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/geo_compare_address
    public func geoCompareAddress(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("geoCompareAddress", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/geo_measure
    public func geoMeasure(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("geoMeasure", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/geo_geojson_analyze
    public func geoGeojsonAnalyze(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("geoGeojsonAnalyze", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/geo_address_quality
    public func geoAddressQuality(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("geoAddressQuality", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/geo_address_autocomplete
    public func geoAddressAutocomplete(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("geoAddressAutocomplete", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/geo_district_boundary
    public func geoDistrictBoundary(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("geoDistrictBoundary", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/geo_neighborhood
    public func geoNeighborhood(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("geoNeighborhood", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/registry_realestate_search
    public func registryRealestateSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("registryRealestateSearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/registry_corporate_search
    public func registryCorporateSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("registryCorporateSearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/registry_realestate_jobs
    public func createRegistryRealestateJob(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickBinary {
        try await callBinary("createRegistryRealestateJob", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/registry_corporate_jobs
    public func createRegistryCorporateJob(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickBinary {
        try await callBinary("createRegistryCorporateJob", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/url_screenshot
    public func screenshot(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickBinary {
        try await callBinary("screenshot", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/youtube_metadata
    public func youtubeMetadata(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("youtubeMetadata", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/youtube_thumbnail
    public func youtubeThumbnail(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickBinary {
        try await callBinary("youtubeThumbnail", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/youtube_subtitle_list
    public func youtubeSubtitleList(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("youtubeSubtitleList", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/youtube_subtitle
    public func youtubeSubtitle(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickBinary {
        try await callBinary("youtubeSubtitle", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/youtube_search
    public func youtubeSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("youtubeSearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/youtube_channel
    public func youtubeChannel(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("youtubeChannel", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/youtube_playlist
    public func youtubePlaylist(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("youtubePlaylist", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/youtube_hashtag
    public func youtubeHashtag(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("youtubeHashtag", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/youtube_comments
    public func youtubeComments(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("youtubeComments", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/tts/jobs
    public func createTtsJob(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("createTtsJob", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/seedance/jobs
    public func createVideoJob(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("createVideoJob", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/html_to_pdf
    public func htmlToPdf(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickBinary {
        try await callBinary("htmlToPdf", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_create
    public func documentCreate(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentCreate", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_list
    public func documentList(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentList", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_get
    public func documentGet(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentGet", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_update
    public func documentUpdate(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentUpdate", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_delete
    public func documentDelete(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentDelete", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_ai_write
    public func documentAiWrite(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentAiWrite", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_quote
    public func documentQuote(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentQuote", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_download
    public func documentDownload(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickBinary {
        try await callBinary("documentDownload", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_quota
    public func documentQuota(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentQuota", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_template
    public func documentTemplate(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentTemplate", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_templates
    public func documentTemplates(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentTemplates", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_assist
    public func documentAssist(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentAssist", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_review
    public func documentReview(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentReview", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_attachment_list
    public func documentAttachmentList(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentAttachmentList", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_attachment_add
    public func documentAttachmentAdd(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentAttachmentAdd", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_attachment_remove
    public func documentAttachmentRemove(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentAttachmentRemove", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_download_bundle
    public func documentDownloadBundle(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickBinary {
        try await callBinary("documentDownloadBundle", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_download_pdf
    public func documentDownloadPdf(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickBinary {
        try await callBinary("documentDownloadPdf", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_workflow_quote
    public func documentWorkflowQuote(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentWorkflowQuote", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_workflow_start
    public func documentWorkflowStart(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentWorkflowStart", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_workflow_get
    public func documentWorkflowGet(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentWorkflowGet", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_workflow_answer
    public func documentWorkflowAnswer(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentWorkflowAnswer", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_workflow_apply
    public func documentWorkflowApply(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentWorkflowApply", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_workflow_cancel
    public func documentWorkflowCancel(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentWorkflowCancel", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_verify
    public func documentVerify(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentVerify", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/document_finalize
    public func documentFinalize(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("documentFinalize", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/form_document
    public func formDocument(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickBinary {
        try await callBinary("formDocument", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/form_document_batch
    public func formBundle(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickBinary {
        try await callBinary("formBundle", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/form_list
    public func formList(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("formList", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/form_fields
    public func formFields(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("formFields", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/form_preview
    public func formPreview(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("formPreview", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/form_ai_fill
    public func formAiFill(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("formAiFill", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/json_to_excel
    public func jsonToExcel(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickBinary {
        try await callBinary("jsonToExcel", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/llm/text_summary
    public func summarize(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("summarize", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/llm/text_polish
    public func polish(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("polish", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/image-generation/generate
    public func generateImages(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("generateImages", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_employment
    public func requestEmployment(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestEmployment", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_personal_income
    public func requestPersonalIncome(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestPersonalIncome", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_nps_join_history
    public func requestNpsJoinHistory(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestNpsJoinHistory", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_nps_deduction_cert
    public func requestNpsDeductionCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestNpsDeductionCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_nps_career_history
    public func requestNpsCareerHistory(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestNpsCareerHistory", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_nps_join_cert
    public func requestNpsJoinCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestNpsJoinCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_nps_career_cert
    public func requestNpsCareerCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestNpsCareerCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_nps_lump_sum_cert
    public func requestNpsLumpSumCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestNpsLumpSumCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_nps_rehabilitation_cert
    public func requestNpsRehabilitationCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestNpsRehabilitationCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_nps_pension_tax_cert
    public func requestNpsPensionTaxCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestNpsPensionTaxCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_nps_pension_payment_cert
    public func requestNpsPensionPaymentCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestNpsPensionPaymentCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_nps_member_cert
    public func requestNpsMemberCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestNpsMemberCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_nps_paid_cert
    public func requestNpsPaidCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestNpsPaidCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_nps_contribution_unpaid_cert
    public func requestNpsContributionUnpaidCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestNpsContributionUnpaidCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_driving_license
    public func requestDrivingLicense(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestDrivingLicense", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_health_checkup
    public func requestHealthCheckup(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestHealthCheckup", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_cash_receipt_deduction
    public func requestCashReceiptDeduction(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestCashReceiptDeduction", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_tax_return_history
    public func requestTaxReturnHistory(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestTaxReturnHistory", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_income_amount_cert
    public func requestIncomeAmountCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestIncomeAmountCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_pension_credit_cert
    public func requestPensionCreditCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestPensionCreditCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_fact_cert
    public func requestFactCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestFactCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_tax_clearance_cert
    public func requestTaxClearanceCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestTaxClearanceCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_income_cert_bundle
    public func requestIncomeCertBundle(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestIncomeCertBundle", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_business_cert_bundle
    public func requestBusinessCertBundle(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestBusinessCertBundle", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_business_registration_cert
    public func requestBusinessRegistrationCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestBusinessRegistrationCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_vat_tax_base_cert
    public func requestVatTaxBaseCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestVatTaxBaseCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_financial_statement_cert
    public func requestFinancialStatementCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestFinancialStatementCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_closure_cert
    public func requestClosureCert(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestClosureCert", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_resident_registration
    public func requestResidentRegistration(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestResidentRegistration", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_resident_registration_cho
    public func requestResidentRegistrationCho(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestResidentRegistrationCho", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_gov24_bundle
    public func requestGov24Bundle(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestGov24Bundle", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_vehicle_register_doc
    public func requestVehicleRegisterDoc(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestVehicleRegisterDoc", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_nps_bundle
    public func requestNpsBundle(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestNpsBundle", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_hometax_bundle
    public func requestHometaxBundle(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestHometaxBundle", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_hometax_biz_bundle
    public func requestHometaxBizBundle(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestHometaxBizBundle", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_efine_license_info
    public func requestEfineLicenseInfo(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestEfineLicenseInfo", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_efine_penalty_points
    public func requestEfinePenaltyPoints(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestEfinePenaltyPoints", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_efine_license_suspension
    public func requestEfineLicenseSuspension(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestEfineLicenseSuspension", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_efine_license_incapacity
    public func requestEfineLicenseIncapacity(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestEfineLicenseIncapacity", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_efine_international_license
    public func requestEfineInternationalLicense(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestEfineInternationalLicense", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_efine_muin_list
    public func requestEfineMuinList(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestEfineMuinList", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_efine_fine_unpaid
    public func requestEfineFineUnpaid(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestEfineFineUnpaid", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_efine_fine_paid
    public func requestEfineFinePaid(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestEfineFinePaid", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_efine_penalty_unpaid
    public func requestEfinePenaltyUnpaid(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestEfinePenaltyUnpaid", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_efine_penalty_paid
    public func requestEfinePenaltyPaid(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestEfinePenaltyPaid", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_efine_violation_check
    public func requestEfineViolationCheck(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestEfineViolationCheck", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_efine_accident_confirm
    public func requestEfineAccidentConfirm(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestEfineAccidentConfirm", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_efine_bundle
    public func requestEfineBundle(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestEfineBundle", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_employment_insurance_burden
    public func requestEmploymentInsuranceBurden(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestEmploymentInsuranceBurden", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_gwangju_water_bill
    public func requestGwangjuWaterBill(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestGwangjuWaterBill", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_tech_cert_verify
    public func requestTechCertVerify(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestTechCertVerify", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_social_insurance_workplace
    public func requestSocialInsuranceWorkplace(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestSocialInsuranceWorkplace", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_nhis_premium_status
    public func requestNhisPremiumStatus(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestNhisPremiumStatus", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_accident_free_7y
    public func requestAccidentFree7y(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestAccidentFree7y", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_franchise_sales_total
    public func requestFranchiseSalesTotal(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestFranchiseSalesTotal", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_biz_purchase_total
    public func requestBizPurchaseTotal(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestBizPurchaseTotal", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_consumer_usage_total
    public func requestConsumerUsageTotal(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestConsumerUsageTotal", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_standard_pay_history
    public func requestStandardPayHistory(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestStandardPayHistory", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_passport_status
    public func requestPassportStatus(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestPassportStatus", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/req_passport_history
    public func requestPassportHistory(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("requestPassportHistory", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/web_scrape
    public func webScrape(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("webScrape", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/web_reader
    public func webReader(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("webReader", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/web_map
    public func webMap(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("webMap", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/web_links
    public func webLinks(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("webLinks", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/web_metadata
    public func webMetadata(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("webMetadata", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/web_sitemap
    public func webSitemap(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("webSitemap", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/web_parse_pdf
    public func webParsePdf(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("webParsePdf", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/web_diff
    public func webDiff(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("webDiff", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/web_extract
    public func webExtract(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("webExtract", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/web_site_search
    public func webSiteSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("webSiteSearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/web_search
    public func webSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("webSearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/web_crawl
    public func webCrawl(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("webCrawl", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/web_batch_scrape
    public func webBatchScrape(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("webBatchScrape", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/price_watch
    public func priceWatch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("priceWatch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/subsidy_program
    public func subsidyProgram(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("subsidyProgram", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/company_news
    public func companyNews(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("companyNews", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/realestate_news
    public func realestateNews(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("realestateNews", params, idempotencyKey: idempotencyKey)
    }

    /// GET /rest/web_jobs/status
    public func getWebJob(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("getWebJob", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/web_llmstxt
    public func webLlmstxt(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("webLlmstxt", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/web_research
    public func webResearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("webResearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/v1/scrape
    public func firecrawlScrape(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("firecrawlScrape", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/v1/map
    public func firecrawlMap(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("firecrawlMap", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/v1/crawl
    public func firecrawlCrawl(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("firecrawlCrawl", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/v1/search
    public func firecrawlSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("firecrawlSearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/v1/batch/scrape
    public func firecrawlBatchScrape(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("firecrawlBatchScrape", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/v1/extract
    public func firecrawlExtract(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("firecrawlExtract", params, idempotencyKey: idempotencyKey)
    }

    /// GET /rest/jina/search
    public func jinaSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("jinaSearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/v2/llmstxt
    public func firecrawlLlmstxt(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("firecrawlLlmstxt", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/v2/deep-research
    public func firecrawlDeepResearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("firecrawlDeepResearch", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/r
    public func jinaReaderPost(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("jinaReaderPost", params, idempotencyKey: idempotencyKey)
    }

    /// POST /rest/deepsearch/v1/chat/completions
    public func jinaDeepSearch(_ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        try await callJSON("jinaDeepSearch", params, idempotencyKey: idempotencyKey)
    }
}
