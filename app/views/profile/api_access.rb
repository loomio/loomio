# frozen_string_literal: true

class Views::Profile::ApiAccess < Views::BasicLayout
  def initialize(api_key:, groups:, base_url: "https://www.loomio.com")
    super(
      title: "API access",
      description: "Your Loomio User API key and group IDs",
      robots: "noindex,nofollow"
    )
    @api_key = api_key
    @groups = groups
    @base_url = base_url
  end

  def view_template
    style do
      raw <<~CSS.html_safe
        .api-access {
          margin: 2rem auto 4rem;
          max-width: 52rem;
          padding: 0 1rem;
        }

        .api-access__card {
          background: white;
          border-radius: 0.75rem;
          box-shadow: 0 1px 3px rgba(0, 0, 0, 0.16);
          margin-top: 1rem;
          padding: 1.5rem;
        }

        .api-access__key,
        .api-access__example {
          background: #f4f4f4;
          border-radius: 0.25rem;
          display: block;
          overflow-wrap: anywhere;
          padding: 0.75rem;
          white-space: pre-wrap;
        }

        .api-access__groups {
          border-collapse: collapse;
          width: 100%;
        }

        .api-access__groups th,
        .api-access__groups td {
          border-bottom: 1px solid #ddd;
          padding: 0.75rem 0.5rem;
          text-align: left;
        }

        .api-access__back {
          display: inline-block;
          margin-bottom: 0.75rem;
          text-decoration: none;
        }

        .api-access__back:hover {
          text-decoration: underline;
        }

        .api-access__note {
          color: #555;
          font-size: 0.9rem;
        }

        .api-access__links li {
          margin-bottom: 0.5rem;
        }
      CSS
    end

    main(class: "api-access") do
      a(class: "api-access__back", href: "/settings") { "← Back to settings" }
      h1 { "API access" }
      p { "Connect scripts, automations, or AI agents to your Loomio account with the User API." }

      section(class: "api-access__card", aria_labelledby: "api-key-heading") do
        h2(id: "api-key-heading") { "Your API key" }
        code(class: "api-access__key") { @api_key }
        p { "Keep this key private — anything using it can act as your account with all of your permissions. Changing your password generates a new key, so update your integrations if you reset it." }

        h3 { "Quick example" }
        p { "Send your key in the Authorization header. For example, to list your groups:" }
        code(class: "api-access__example") do
          "curl #{@base_url}/api/user0/groups \\\n  -H 'Authorization: Bearer YOUR_API_KEY'"
        end
        p(class: "api-access__note") do
          plain "Passing "
          code { "?api_key=..." }
          plain " in the URL is not supported. Always send it in the header."
        end
        p do
          plain "See the "
          a(href: "/docs/en/user_manual/integrations/api/user-api") { "User API documentation" }
          plain " for all endpoints and examples — you can also point an AI agent directly at it."
        end
      end

      section(class: "api-access__card", aria_labelledby: "group-ids-heading") do
        h2(id: "group-ids-heading") { "Your group IDs" }
        if @groups.any?
          p do
            plain "Use these IDs when an endpoint asks for a "
            code { "group_id" }
            plain "."
          end
          table(class: "api-access__groups") do
            thead do
              tr do
                th(scope: "col") { "Group" }
                th(scope: "col") { "ID" }
              end
            end
            tbody do
              @groups.each do |group|
                tr do
                  td { a(href: "/g/#{group.key}") { group.name } }
                  td { code { group.id.to_s } }
                end
              end
            end
          end
        else
          p { "You don't belong to any active groups yet." }
        end
      end
    end
  end

  private

  def render_head
    super
    meta(name: "referrer", content: "no-referrer")
  end

  def render_plausible
  end
end
