class NewsApiService
    include HTTParty                                                       
    base_uri "https://newsapi.org/v2"
                                                                           
    def initialize
      @api_key = ENV["NEWS_API_KEY"]
    end
                                                                           
    def top_headlines(category: nil, page_size: 12)
      Rails.cache.fetch("top_headlines_#{category}", expires_in:           
  15.minutes) do  
        response = self.class.get("/top-headlines", query: {
          language: "en",                                                   
          category: category,                                              
          pageSize: page_size,                                             
          apiKey: @api_key                                                 
        })        
        response.parsed_response["articles"] || []
      end                                                                  
    end
                                                                           
    def world_news(page_size: 12)
      Rails.cache.fetch("world_news", expires_in: 15.minutes) do
        response = self.class.get("/top-headlines", query: {
          sources: "bbc-news,reuters,associated-press",                    
          pageSize: page_size,                                             
          apiKey: @api_key                                                 
        })                                                                 
        response.parsed_response["articles"] || []
      end
    end
  end
