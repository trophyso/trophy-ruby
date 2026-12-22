# Reference
## Achievements
<details><summary><code>client.achievements.<a href="/lib/trophy/achievements/client.rb">all</a>() -> Internal::Types::Array[Trophy::Types::AchievementWithStatsResponse]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get all achievements and their completion stats.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.achievements.all(user_attributes: "plan-type:premium,region:us-east")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**user_attributes:** `String` — Optional colon-delimited user attributes in the format attribute:value,attribute:value. Only achievements accessible to a user with the provided attributes will be returned.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Achievements::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.achievements.<a href="/lib/trophy/achievements/client.rb">complete</a>(key, request) -> Trophy::Types::AchievementCompletionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Mark an achievement as completed for a user.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.achievements.complete(
  key: "finish-onboarding",
  user: {
    email: "user@example.com",
    tz: "Europe/London",
    subscribe_to_emails: true,
    id: "user-id"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**key:** `String` — Unique reference of the achievement as set when created.
    
</dd>
</dl>

<dl>
<dd>

**user:** `Trophy::Types::UpsertedUser` — The user that completed the achievement.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Achievements::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Rewards
<details><summary><code>client.rewards.<a href="/lib/trophy/rewards/client.rb">redeem</a>(key, request) -> Trophy::Types::RedeemRewardResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Redeem a reward for a user.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.rewards.redeem(
  key: "key",
  user: {
    id: "user-id"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**key:** `String` — The key of the reward to redeem.
    
</dd>
</dl>

<dl>
<dd>

**user:** `Trophy::Types::UpsertedUser` — The user redeeming the reward. The user must already exist.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Rewards::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Metrics
<details><summary><code>client.metrics.<a href="/lib/trophy/metrics/client.rb">event</a>(key, request) -> Trophy::Types::EventResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Increment or decrement the value of a metric for a user.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.metrics.event(
  key: "words-written",
  idempotency_key: "e4296e4b-8493-4bd1-9c30-5a1a9ac4d78f",
  user: {
    email: "user@example.com",
    tz: "Europe/London",
    attributes: {
      department: "engineering",
      role: "developer"
    },
    id: "18"
  },
  value: 750,
  attributes: {
    category: "writing",
    source: "mobile-app"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**key:** `String` — Unique reference of the metric as set when created.
    
</dd>
</dl>

<dl>
<dd>

**idempotency_key:** `String` — The idempotency key for the event.
    
</dd>
</dl>

<dl>
<dd>

**user:** `Trophy::Types::UpsertedUser` — The user that triggered the event.
    
</dd>
</dl>

<dl>
<dd>

**value:** `Integer` — The value to add to the user's current total for the given metric.
    
</dd>
</dl>

<dl>
<dd>

**attributes:** `Internal::Types::Hash[String, String]` — Event attributes as key-value pairs. Keys must match existing event attributes set up in the Trophy dashboard.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Metrics::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Users
<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">create</a>(request) -> Trophy::Types::User</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a new user.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.create(id: "user-id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Trophy::Types::UpsertedUser` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">get</a>(id) -> Trophy::Types::User</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a single user.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.get(id: "userId")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — ID of the user to get.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">identify</a>(id, request) -> Trophy::Types::User</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Identify a user.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.identify(
  id: "id",
  email: "user@example.com",
  tz: "Europe/London",
  sign_up_date: "2020-08-20",
  attributes: {
    department: "engineering",
    role: "developer"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — ID of the user to identify.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Trophy::Types::UpdatedUser` — The user object.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">update</a>(id, request) -> Trophy::Types::User</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update a user.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.update(
  id: "id",
  email: "user@example.com",
  tz: "Europe/London",
  attributes: {
    department: "engineering",
    role: "developer"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — ID of the user to update.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Trophy::Types::UpdatedUser` — The user object.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">get_preferences</a>(id) -> Trophy::Types::UserPreferencesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a user's notification, streak and agentic messaging preferences.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.get_preferences(id: "user-123")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The user's ID in your database.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">update_preferences</a>(id, request) -> Trophy::Types::UserPreferencesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update a user's notification, streak and agentic messaging preferences. Streak preferences other than `streak.enabled` require streak customization to be enabled in your Trophy dashboard settings.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.update_preferences(
  id: "user-123",
  notifications: {
    streak_reminder: ["email"]
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The user's ID in your database.
    
</dd>
</dl>

<dl>
<dd>

**notifications:** `Trophy::Types::NotificationPreferences` 
    
</dd>
</dl>

<dl>
<dd>

**streak:** `Trophy::Types::StreakPreferences` 
    
</dd>
</dl>

<dl>
<dd>

**messaging:** `Trophy::Types::MessagingPreferences` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">all_metrics</a>(id) -> Internal::Types::Array[Trophy::Types::MetricResponse]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a single user's progress against all active metrics.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.all_metrics(id: "userId")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — ID of the user
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">single_metric</a>(id, key) -> Trophy::Types::MetricResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a user's progress against a single active metric.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.single_metric(
  id: "userId",
  key: "key"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — ID of the user.
    
</dd>
</dl>

<dl>
<dd>

**key:** `String` — Unique key of the metric.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">metric_event_summary</a>(id, key) -> Internal::Types::Array[Trophy::Users::Types::UsersMetricEventSummaryResponseItem]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a summary of metric events over time for a user.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.metric_event_summary(
  id: "userId",
  key: "words-written",
  aggregation: "daily",
  start_date: "2024-01-01",
  end_date: "2024-01-31"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — ID of the user.
    
</dd>
</dl>

<dl>
<dd>

**key:** `String` — Unique key of the metric.
    
</dd>
</dl>

<dl>
<dd>

**aggregation:** `Trophy::Users::Types::UsersMetricEventSummaryRequestAggregation` — The time period over which to aggregate the event data.
    
</dd>
</dl>

<dl>
<dd>

**start_date:** `String` — The start date for the data range in YYYY-MM-DD format. The startDate must be before the endDate, and the date range must not exceed 400 days.
    
</dd>
</dl>

<dl>
<dd>

**end_date:** `String` — The end date for the data range in YYYY-MM-DD format. The endDate must be after the startDate, and the date range must not exceed 400 days.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">achievements</a>(id) -> Internal::Types::Array[Trophy::Types::UserAchievementWithStatsResponse]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a user's achievements.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.achievements(
  id: "userId",
  include_incomplete: "true"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — ID of the user.
    
</dd>
</dl>

<dl>
<dd>

**include_incomplete:** `String` — When set to 'true', returns both completed and incomplete achievements for the user. When omitted or set to any other value, returns only completed achievements.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">rewards</a>(id) -> Internal::Types::Array[Trophy::Types::UserRewardResponse]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get rewards awarded to a user. Filter by redeemed state and the date the reward was awarded.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.rewards(
  id: "id",
  redeemed: true,
  start_date: "startDate",
  end_date: "endDate",
  skip: 1,
  limit: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The ID of the user in your database.
    
</dd>
</dl>

<dl>
<dd>

**redeemed:** `Internal::Types::Boolean` — When set, only return rewards that have or have not been redeemed.
    
</dd>
</dl>

<dl>
<dd>

**start_date:** `String` — Inclusive start of the awarded-at range, as YYYY-MM-DD in UTC.
    
</dd>
</dl>

<dl>
<dd>

**end_date:** `String` — Inclusive end of the awarded-at range, as YYYY-MM-DD in UTC.
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of rewards to skip. Defaults to 0.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Maximum number of rewards to return. Defaults to 100 and cannot exceed 100.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">goals</a>(id) -> Internal::Types::Array[Trophy::Types::GoalResponse]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a user's goals, each with its steps. Filter by status, and page through them with `skip` and `limit`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.goals(
  id: "user-123",
  status: "active",
  skip: 1,
  limit: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The user's ID in your database.
    
</dd>
</dl>

<dl>
<dd>

**status:** `Trophy::Types::GoalStatus` — When set, only return goals with this status. A goal's steps come with it, whatever their own status.
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of goals to skip. Defaults to 0.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Maximum number of goals to return. Defaults to 100 and cannot exceed 100.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">create_goal</a>(id, request) -> Trophy::Types::GoalResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a goal for a user, or with `parent` a step at the end of that goal's steps.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.create_goal(
  id: "user-123",
  key: "spanish-exam",
  label: "Spanish B1 exam",
  completion: "none",
  due_at: "2026-11-20T09:00:00Z"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The user's ID in your database.
    
</dd>
</dl>

<dl>
<dd>

**key:** `String` — The goal's key, unique per user. 1–100 letters, numbers, hyphens or underscores, and not `plural` or `singular`.
    
</dd>
</dl>

<dl>
<dd>

**parent:** `String` — The key of a goal to add this to as a step, after its last. The parent can't be a step, can't have more than 100 steps, and the request can't have `steps`.
    
</dd>
</dl>

<dl>
<dd>

**label:** `String` — What the goal is, as messages name it, e.g. "Spanish B1 exam".
    
</dd>
</dl>

<dl>
<dd>

**completion:** `Trophy::Types::GoalCompletion` — How the goal is completed. Defaults to `manual`.
    
</dd>
</dl>

<dl>
<dd>

**due_at:** `String` — When the goal is due, as an ISO 8601 date and time. Without an offset, it's in the user's timezone. Required with `completion: none`.
    
</dd>
</dl>

<dl>
<dd>

**completed_at:** `String` — When the user completed the goal, if they already have, as an ISO 8601 date and time. Without an offset, it's in the user's timezone, and a time after now is read as now. Not with `completion: none`, which is never completed, or `completion: metric`, which completes when its metric reaches the target.
    
</dd>
</dl>

<dl>
<dd>

**metric:** `String` — The metric's key. Required with `completion: metric`, and only for it.
    
</dd>
</dl>

<dl>
<dd>

**target:** `Integer` — The metric total that completes it. Required with `completion: metric`, and only for it.
    
</dd>
</dl>

<dl>
<dd>

**start:** `String` — `completion: metric` only. The date, in the user's timezone, the metric total counts from. Defaults to today.
    
</dd>
</dl>

<dl>
<dd>

**steps:** `Internal::Types::Array[Trophy::Types::GoalStepRequest]` — The goal's steps, in order, each with its own key.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">get_goal</a>(id, key) -> Trophy::Types::GoalResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a user's goal or step by its key, with a goal's steps.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.get_goal(
  id: "user-123",
  key: "spanish-exam"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The user's ID in your database.
    
</dd>
</dl>

<dl>
<dd>

**key:** `String` — The goal's or step's key.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">delete_goal</a>(id, key) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete a user's goal.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.delete_goal(
  id: "user-123",
  key: "spanish-exam"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The user's ID in your database.
    
</dd>
</dl>

<dl>
<dd>

**key:** `String` — The goal's key.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">update_goal</a>(id, key, request) -> Trophy::Types::GoalResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update a goal for a user.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.update_goal(
  id: "user-123",
  key: "first-essay",
  completed_at: "2026-11-12T14:21:08Z"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The user's ID in your database.
    
</dd>
</dl>

<dl>
<dd>

**key:** `String` — The goal's key.
    
</dd>
</dl>

<dl>
<dd>

**label:** `String` — What the goal is, as messages name it. Null clears it.
    
</dd>
</dl>

<dl>
<dd>

**completion:** `Trophy::Types::GoalCompletion` — How the goal is completed. Changing it to `none` uncompletes the goal, and needs it to have a `dueAt`; changing it to `metric` needs a `metric` and `target`.
    
</dd>
</dl>

<dl>
<dd>

**due_at:** `String` — When the goal is due, as an ISO 8601 date and time. Without an offset, it's in the user's timezone. Null clears it, except with `completion: none`.
    
</dd>
</dl>

<dl>
<dd>

**completed_at:** `String` — When the user completed the goal, as an ISO 8601 date and time. Without an offset, it's in the user's timezone, and a time after now is read as now. Null uncompletes it. Not with `completion: none`, which is never completed, or `completion: metric`, which completes when its metric reaches the target.
    
</dd>
</dl>

<dl>
<dd>

**metric:** `String` — `completion: metric` only. The metric's key. Changing the metric, target or start checks the goal against its target again, which can complete or uncomplete it; other changes leave a completed goal completed.
    
</dd>
</dl>

<dl>
<dd>

**target:** `Integer` — `completion: metric` only. The metric total that completes it.
    
</dd>
</dl>

<dl>
<dd>

**start:** `String` — `completion: metric` only. The date, in the user's timezone, the metric total counts from.
    
</dd>
</dl>

<dl>
<dd>

**steps:** `Internal::Types::Array[Trophy::Types::GoalStepRequest]` — Replaces the goal's steps, in order: a step whose key the goal has is updated, the others are added, and steps left out are deleted. Not for a step, since steps are one level deep.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">complete_objective</a>(id, key, request) -> Trophy::Types::ObjectiveCompletionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Mark an API activation objective as completed for a user.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.complete_objective(
  id: "user-123",
  key: "finish-onboarding"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The user's ID in your database.
    
</dd>
</dl>

<dl>
<dd>

**key:** `String` — The activation objective's key.
    
</dd>
</dl>

<dl>
<dd>

**completed_at:** `String` — When the user completed the objective, in ISO 8601.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">streak</a>(id) -> Trophy::Types::StreakResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a user's streak data.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.streak(
  id: "userId",
  history_periods: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — ID of the user.
    
</dd>
</dl>

<dl>
<dd>

**history_periods:** `Integer` — The number of past streak periods to include in the streakHistory field of the  response.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">points</a>(id, key) -> Trophy::Types::GetUserPointsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a user's points for a specific points system.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.points(
  id: "userId",
  key: "points-system-key",
  awards: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — ID of the user.
    
</dd>
</dl>

<dl>
<dd>

**key:** `String` — Key of the points system.
    
</dd>
</dl>

<dl>
<dd>

**awards:** `Integer` — The number of recent point awards to return.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">points_boosts</a>(id, key) -> Internal::Types::Array[Trophy::Types::PointsBoost]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get active points boosts for a user in a specific points system. Returns both global boosts the user is eligible for and user-specific boosts.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.points_boosts(
  id: "userId",
  key: "points-system-key"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — ID of the user.
    
</dd>
</dl>

<dl>
<dd>

**key:** `String` — Key of the points system.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">points_event_summary</a>(id, key) -> Internal::Types::Array[Trophy::Users::Types::UsersPointsEventSummaryResponseItem]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a summary of points awards over time for a user for a specific points system.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.points_event_summary(
  id: "userId",
  key: "points-system-key",
  aggregation: "daily",
  start_date: "2024-01-01",
  end_date: "2024-01-31"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — ID of the user.
    
</dd>
</dl>

<dl>
<dd>

**key:** `String` — Key of the points system.
    
</dd>
</dl>

<dl>
<dd>

**aggregation:** `Trophy::Users::Types::UsersPointsEventSummaryRequestAggregation` — The time period over which to aggregate the event data.
    
</dd>
</dl>

<dl>
<dd>

**start_date:** `String` — The start date for the data range in YYYY-MM-DD format. The startDate must be before the endDate, and the date range must not exceed 400 days.
    
</dd>
</dl>

<dl>
<dd>

**end_date:** `String` — The end date for the data range in YYYY-MM-DD format. The endDate must be after the startDate, and the date range must not exceed 400 days.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">leaderboard</a>(id, key) -> Trophy::Types::UserLeaderboardResponseWithHistory</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a user's rank, value, and daily ranking history for a specific leaderboard.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.leaderboard(
  id: "user-123",
  key: "weekly-words",
  run: "2025-01-15",
  num_events: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The user's ID in your database.
    
</dd>
</dl>

<dl>
<dd>

**key:** `String` — Unique key of the leaderboard as set when created.
    
</dd>
</dl>

<dl>
<dd>

**run:** `String` — Specific run date in YYYY-MM-DD format. If not provided, returns the user's current run, in their timezone, or the last run once the leaderboard has ended.
    
</dd>
</dl>

<dl>
<dd>

**num_events:** `Integer` — The number of days to return in the leaderboard history for the user.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/trophy/users/client.rb">wrapped</a>(id) -> Trophy::Types::WrappedResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a user's year-in-review wrapped data.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.wrapped(
  id: "user-123",
  year: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The user's ID in your database.
    
</dd>
</dl>

<dl>
<dd>

**year:** `Integer` — The year to get wrapped data for. Defaults to the current year. Must be an integer between 1 and the current year.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Streaks
<details><summary><code>client.streaks.<a href="/lib/trophy/streaks/client.rb">list</a>() -> Internal::Types::Array[Trophy::Types::BulkStreakResponseItem]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the streak lengths of a list of users, ranked by streak length from longest to shortest.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.streaks.list(user_ids: ["userIds"])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**user_ids:** `String` — A list of up to 100 user IDs.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Streaks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Points
<details><summary><code>client.points.<a href="/lib/trophy/points/client.rb">summary</a>(key) -> Internal::Types::Array[Trophy::Types::PointsRange]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a breakdown of the number of users with points in each range.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.points.summary(
  key: "points-system-key",
  user_attributes: "plan-type:premium,region:us-east"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**key:** `String` — Key of the points system.
    
</dd>
</dl>

<dl>
<dd>

**user_attributes:** `String` — Optional colon-delimited user attribute filters in the format attribute:value,attribute:value. Only users matching ALL specified attributes will be included in the points breakdown.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Points::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.points.<a href="/lib/trophy/points/client.rb">system</a>(key) -> Trophy::Types::PointsSystemResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a points system with its triggers.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.points.system(key: "points-system-key")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**key:** `String` — Key of the points system.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Points::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.points.<a href="/lib/trophy/points/client.rb">boosts</a>(key) -> Internal::Types::Array[Trophy::Types::PointsBoost]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get all global boosts for a points system. Finished boosts are excluded by default.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.points.boosts(
  key: "points-system-key",
  include_finished: true
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**key:** `String` — Key of the points system.
    
</dd>
</dl>

<dl>
<dd>

**include_finished:** `Internal::Types::Boolean` — When set to 'true', boosts that have finished (past their end date) will be included in the response. By default, finished boosts are excluded.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Points::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.points.<a href="/lib/trophy/points/client.rb">levels</a>(key) -> Internal::Types::Array[Trophy::Types::PointsLevel]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get all levels for a points system.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.points.levels(key: "points-system-key")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**key:** `String` — Key of the points system.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Points::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.points.<a href="/lib/trophy/points/client.rb">level_summary</a>(key) -> Internal::Types::Array[Trophy::Types::PointsLevelSummaryResponseItem]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a breakdown of the number of users at each level in a points system.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.points.level_summary(key: "points-system-key")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**key:** `String` — Key of the points system.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Points::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Leaderboards
<details><summary><code>client.leaderboards.<a href="/lib/trophy/leaderboards/client.rb">all</a>() -> Internal::Types::Array[Trophy::Leaderboards::Types::LeaderboardsAllResponseItem]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get all leaderboards for your organization. Finished leaderboards are excluded by default.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.leaderboards.all(include_finished: true)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**include_finished:** `Internal::Types::Boolean` — When set to 'true', leaderboards with status 'finished' will be included in the response. By default, finished leaderboards are excluded.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Leaderboards::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.leaderboards.<a href="/lib/trophy/leaderboards/client.rb">get</a>(key) -> Trophy::Types::LeaderboardResponseWithRankings</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a specific leaderboard by its key.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.leaderboards.get(
  key: "weekly-words",
  offset: 1,
  limit: 1,
  run: "2025-01-15",
  user_id: "user-123",
  user_attributes: "city:London"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**key:** `String` — Unique key of the leaderboard as set when created.
    
</dd>
</dl>

<dl>
<dd>

**offset:** `Integer` — Number of rankings to skip for pagination.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Maximum number of rankings to return. Cannot be greater than the size of the leaderboard.
    
</dd>
</dl>

<dl>
<dd>

**run:** `String` — Specific run date in YYYY-MM-DD format, on or before today in any timezone. If not provided, returns the current run, in the timezone of the user given by userId, or in UTC without one, or the last run once the leaderboard has ended.
    
</dd>
</dl>

<dl>
<dd>

**user_id:** `String` — When provided, offset is relative to this user's position on the leaderboard. If the user is not found in the leaderboard, returns empty rankings array.
    
</dd>
</dl>

<dl>
<dd>

**user_attributes:** `String` — Attribute key and value to filter the rankings by, separated by a colon. For example, `city:London`. This parameter is required, and only valid for leaderboards with a breakdown attribute.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Leaderboards::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Attributes
<details><summary><code>client.admin.attributes.<a href="/lib/trophy/admin/attributes/client.rb">list</a>() -> Internal::Types::Array[Trophy::Types::AdminAttribute]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List attributes.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.attributes.list(
  limit: 1,
  skip: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Number of records to return.
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of records to skip from the start of the list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Attributes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.attributes.<a href="/lib/trophy/admin/attributes/client.rb">create</a>(request) -> Trophy::Types::CreateAttributesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create attributes.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.attributes.create(request: [{
  name: "Plan",
  key: "plan",
  type: "user"
}, {
  name: "Device",
  key: "device",
  type: "event"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::CreateAttributeRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Attributes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.attributes.<a href="/lib/trophy/admin/attributes/client.rb">delete</a>() -> Trophy::Types::DeleteAttributesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete attributes by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.attributes.delete(ids: %w[550e8400-e29b-41d4-a716-446655440000 550e8400-e29b-41d4-a716-446655440001])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**ids:** `String` — Attribute IDs to delete. Repeat the query param or provide a comma-separated list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Attributes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.attributes.<a href="/lib/trophy/admin/attributes/client.rb">update</a>(request) -> Trophy::Types::UpdateAttributesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update attributes by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.attributes.update(request: [{
  id: "550e8400-e29b-41d4-a716-446655440000",
  name: "Subscription Plan"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::UpdateAttributeRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Attributes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.attributes.<a href="/lib/trophy/admin/attributes/client.rb">get</a>(id) -> Trophy::Types::AdminAttribute</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get an attribute by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.attributes.get(id: "550e8400-e29b-41d4-a716-446655440000")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The UUID of the attribute to retrieve.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Attributes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Achievements
<details><summary><code>client.admin.achievements.<a href="/lib/trophy/admin/achievements/client.rb">list</a>() -> Internal::Types::Array[Trophy::Types::AdminAchievement]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List achievements.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.achievements.all
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Number of records to return.
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of records to skip from the start of the list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Achievements::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.achievements.<a href="/lib/trophy/admin/achievements/client.rb">create</a>(request) -> Trophy::Types::CreateAchievementsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create achievements. Trigger-specific fields are required based on `trigger`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.achievements.create(request: [{
  name: "First Workout",
  trigger: "metric",
  metric_id: "660f9500-f30c-42e5-b827-557766550001",
  metric_value: 1
}, {
  name: "Custom Unlock",
  trigger: "api",
  key: "custom-unlock"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::CreateAchievementRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Achievements::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.achievements.<a href="/lib/trophy/admin/achievements/client.rb">delete</a>() -> Trophy::Types::DeleteAchievementsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete achievements by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.achievements.delete(ids: %w[550e8400-e29b-41d4-a716-446655440000 550e8400-e29b-41d4-a716-446655440001])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**ids:** `String` — Achievement IDs to delete. Repeat the query param or provide a comma-separated list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Achievements::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.achievements.<a href="/lib/trophy/admin/achievements/client.rb">update</a>(request) -> Trophy::Types::UpdateAchievementsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update achievements by ID. Maximum 100 achievements per request. Only provided fields are updated; omitted fields are preserved.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.achievements.update(request: [{
  id: "550e8400-e29b-41d4-a716-446655440000",
  name: "First Workout Completed",
  status: "active"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::UpdateAchievementRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Achievements::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.achievements.<a href="/lib/trophy/admin/achievements/client.rb">get</a>(id) -> Trophy::Types::AdminAchievement</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get an achievement by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.achievements.get(id: "550e8400-e29b-41d4-a716-446655440000")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The UUID of the achievement to retrieve.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Achievements::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Rewards
<details><summary><code>client.admin.rewards.<a href="/lib/trophy/admin/rewards/client.rb">list</a>() -> Internal::Types::Array[Trophy::Types::AdminReward]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List rewards.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.rewards.list(
  limit: 1,
  skip: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Number of records to return.
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of records to skip from the start of the list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Rewards::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.rewards.<a href="/lib/trophy/admin/rewards/client.rb">create</a>(request) -> Trophy::Types::CreateRewardsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create rewards. Optionally include triggers in each reward payload to create them alongside the reward. A reward with any invalid trigger is not created.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.rewards.create(request: [{
  name: "Welcome bonus",
  key: "welcome-bonus",
  description: "Points for finishing onboarding",
  type: "points",
  points_system_id: "660f9500-f30c-42e5-b827-557766550001",
  points: 100,
  max_redemptions: 1,
  triggers: [{
    type: "achievement",
    status: "active",
    achievement_id: "770a0600-a41d-43f6-c938-668877660002"
  }]
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::CreateRewardRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Rewards::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.rewards.<a href="/lib/trophy/admin/rewards/client.rb">delete</a>() -> Trophy::Types::DeleteRewardsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete rewards by ID. Maximum 100 reward IDs per request. A deleted reward's triggers are deleted too.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.rewards.delete(ids: ["550e8400-e29b-41d4-a716-446655440000"])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**ids:** `String` — Reward IDs to delete. Can be repeated or comma-separated.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Rewards::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.rewards.<a href="/lib/trophy/admin/rewards/client.rb">update</a>(request) -> Trophy::Types::UpdateRewardsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update rewards by ID. Maximum 100 rewards per request. Only provided fields are updated; omitted fields are preserved. Use the reward triggers endpoints to change a reward's triggers.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.rewards.update(request: [{
  id: "550e8400-e29b-41d4-a716-446655440000",
  status: "active",
  points: 150
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::UpdateRewardRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Rewards::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.rewards.<a href="/lib/trophy/admin/rewards/client.rb">get</a>(id) -> Trophy::Types::AdminReward</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a reward by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.rewards.get(id: "550e8400-e29b-41d4-a716-446655440000")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The ID of the reward.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Rewards::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Metrics
<details><summary><code>client.admin.metrics.<a href="/lib/trophy/admin/metrics/client.rb">list</a>() -> Internal::Types::Array[Trophy::Types::CreatedMetric]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List metrics.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.metrics.list(
  limit: 1,
  skip: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Number of records to return.
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of records to skip from the start of the list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Metrics::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.metrics.<a href="/lib/trophy/admin/metrics/client.rb">create</a>(request) -> Trophy::Types::CreateMetricsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create metrics.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.metrics.create(request: [{
  name: "Invites Sent",
  key: "invites-sent"
}, {
  name: "Revenue",
  key: "revenue",
  unit_type: "currency",
  units: "USD"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::CreateMetricRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Metrics::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.metrics.<a href="/lib/trophy/admin/metrics/client.rb">delete</a>() -> Trophy::Types::DeleteMetricsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete metrics by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.metrics.delete(ids: %w[550e8400-e29b-41d4-a716-446655440000 550e8400-e29b-41d4-a716-446655440001])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**ids:** `String` — Metric IDs to delete. Repeat the query param or provide a comma-separated list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Metrics::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.metrics.<a href="/lib/trophy/admin/metrics/client.rb">update</a>(request) -> Trophy::Types::UpdateMetricsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update metrics by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.metrics.update(request: [{
  id: "550e8400-e29b-41d4-a716-446655440000",
  name: "Invites Completed",
  units: "invites"
}, {
  id: "550e8400-e29b-41d4-a716-446655440001",
  unit_type: "number",
  units: "dollars"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::UpdateMetricRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Metrics::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.metrics.<a href="/lib/trophy/admin/metrics/client.rb">get</a>(id) -> Trophy::Types::CreatedMetric</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a metric by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.metrics.get(id: "550e8400-e29b-41d4-a716-446655440000")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The UUID of the metric to retrieve.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Metrics::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.metrics.<a href="/lib/trophy/admin/metrics/client.rb">batch_events</a>(request) -> Trophy::Types::BatchEventsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Submit up to 1,000 metric events for asynchronous processing.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.metrics.batch_events(request: [{
  key: "words-written",
  user: {
    id: "18",
    email: "user@example.com",
    tz: "Europe/London",
    attributes: {
      department: "engineering",
      role: "developer"
    }
  },
  value: 750,
  attributes: {
    category: "writing",
    source: "mobile-app"
  },
  idempotency_key: "e4296e4b-8493-4bd1-9c30-5a1a9ac4d78f"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::BatchMetricEvent]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Metrics::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.metrics.<a href="/lib/trophy/admin/metrics/client.rb">set_baselines</a>(request) -> Trophy::Types::SetMetricBaselinesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Set historical metric totals for users from before tracking started in Trophy.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.metrics.set_baselines(baselines: [{
  user: {
    id: "user-123",
    email: "user@example.com",
    tz: "Europe/London"
  },
  metric_id: "d01dcbcb-d51e-4c12-b054-dc811dcdc623",
  value: 48000
}, {
  user: {
    id: "user-456"
  },
  metric_id: "d01dcbcb-d51e-4c12-b054-dc811dcdc623",
  value: 1200
}, {
  user: {
    id: "user-456"
  },
  metric_id: "d01dcbcb-d51e-4c12-b054-dc811dcdc623",
  event_attribute: {
    attribute_id: "4f1c2a9e-7b3d-4e9a-9c51-0d2e5f7b8c34",
    attribute_value: "web"
  },
  value: 800
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**baselines:** `Internal::Types::Array[Trophy::Admin::Metrics::Types::SetMetricBaselinesRequestBaselinesItem]` — Baselines to set. Maximum 100 per request.
    
</dd>
</dl>

<dl>
<dd>

**notify:** `Internal::Types::Boolean` — Send achievement emails, push notifications, and webhooks for any achievements completed. Defaults to false.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Metrics::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Entitlements
<details><summary><code>client.admin.entitlements.<a href="/lib/trophy/admin/entitlements/client.rb">list</a>() -> Internal::Types::Array[Trophy::Types::AdminEntitlement]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List entitlements.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.entitlements.list(
  limit: 1,
  skip: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Number of records to return.
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of records to skip from the start of the list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Entitlements::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.entitlements.<a href="/lib/trophy/admin/entitlements/client.rb">create</a>(request) -> Trophy::Types::CreateEntitlementsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create entitlements.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.entitlements.create(request: [{
  key: "unlimited-exports",
  name: "Unlimited exports",
  description: "Export reports to CSV and PDF without monthly limits."
}, {
  key: "priority-support",
  name: "Priority support"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::CreateEntitlementRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Entitlements::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.entitlements.<a href="/lib/trophy/admin/entitlements/client.rb">delete</a>() -> Trophy::Types::DeleteEntitlementsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete entitlements by ID. Deleted entitlements are removed from any plans they were attached to.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.entitlements.delete(ids: %w[660e8400-e29b-41d4-a716-446655440000 660e8400-e29b-41d4-a716-446655440001])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**ids:** `String` — Entitlement IDs to delete. Repeat the query param or provide a comma-separated list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Entitlements::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.entitlements.<a href="/lib/trophy/admin/entitlements/client.rb">update</a>(request) -> Trophy::Types::UpdateEntitlementsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update entitlements by ID. Fields you leave out don't change.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.entitlements.update(request: [{
  id: "660e8400-e29b-41d4-a716-446655440000",
  name: "Unlimited data exports",
  description: "Export CSV, PDF, and JSON reports."
}, {
  id: "660e8400-e29b-41d4-a716-446655440001"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::UpdateEntitlementRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Entitlements::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.entitlements.<a href="/lib/trophy/admin/entitlements/client.rb">get</a>(id) -> Trophy::Types::AdminEntitlement</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get an entitlement by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.entitlements.get(id: "660e8400-e29b-41d4-a716-446655440000")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The UUID of the entitlement to retrieve.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Entitlements::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Plans
<details><summary><code>client.admin.plans.<a href="/lib/trophy/admin/plans/client.rb">list</a>() -> Internal::Types::Array[Trophy::Types::AdminPlan]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List plans.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.plans.list(
  limit: 1,
  skip: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Number of records to return.
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of records to skip from the start of the list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Plans::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.plans.<a href="/lib/trophy/admin/plans/client.rb">create</a>(request) -> Trophy::Types::CreatePlansResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create plans.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.plans.create(request: [{
  key: "pro",
  name: "Pro",
  price: 10,
  interval: "month",
  worth: 120,
  entitlement_ids: ["660e8400-e29b-41d4-a716-446655440000"]
}, {
  key: "quarterly",
  name: "Quarterly",
  price: 25,
  interval: "month",
  interval_count: 3,
  worth: 120
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::CreatePlanRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Plans::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.plans.<a href="/lib/trophy/admin/plans/client.rb">delete</a>() -> Trophy::Types::DeletePlansResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete plans by ID. Subscriptions to a deleted plan stay, with `plan` set to `null`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.plans.delete(ids: %w[550e8400-e29b-41d4-a716-446655440000 550e8400-e29b-41d4-a716-446655440001])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**ids:** `String` — Plan IDs to delete. Repeat the query param or provide a comma-separated list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Plans::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.plans.<a href="/lib/trophy/admin/plans/client.rb">update</a>(request) -> Trophy::Types::UpdatePlansResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update plans by ID. Fields you leave out don't change.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.plans.update(request: [{
  id: "550e8400-e29b-41d4-a716-446655440000",
  name: "Pro (annual)",
  price: 100,
  interval: "year"
}, {
  id: "550e8400-e29b-41d4-a716-446655440001",
  worth: 150
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::UpdatePlanRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Plans::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.plans.<a href="/lib/trophy/admin/plans/client.rb">get</a>(id) -> Trophy::Types::AdminPlan</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a plan by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.plans.get(id: "550e8400-e29b-41d4-a716-446655440000")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The UUID of the plan to retrieve.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Plans::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Subscriptions
<details><summary><code>client.admin.subscriptions.<a href="/lib/trophy/admin/subscriptions/client.rb">list</a>() -> Internal::Types::Array[Trophy::Types::AdminSubscription]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List a user's subscriptions.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.subscriptions.list(
  user_id: "user-123",
  limit: 1,
  skip: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**user_id:** `String` — The user's ID in your database.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Number of records to return.
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of records to skip from the start of the list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Subscriptions::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.subscriptions.<a href="/lib/trophy/admin/subscriptions/client.rb">set</a>(request) -> Trophy::Types::SetSubscriptionsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create or replace subscriptions, each matched by `userId` and `key`. Send the whole subscription each time: fields you leave out reset to their defaults.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.subscriptions.set(request: [{
  user_id: "user-123",
  key: "sub_1QxYz",
  plan: "pro",
  status: "trialing",
  product: "pro_monthly",
  started_at: "2026-09-10T09:00:00Z",
  trial_ends_at: "2026-09-17T09:00:00Z",
  period_ends_at: "2026-09-17T09:00:00Z"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::SetSubscriptionRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Subscriptions::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.subscriptions.<a href="/lib/trophy/admin/subscriptions/client.rb">delete</a>() -> Trophy::Types::DeleteSubscriptionsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete subscriptions by ID. Subscriptions from Stripe or RevenueCat are read-only, so each of their IDs is returned as an issue.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.subscriptions.delete(ids: %w[3c2b1a0f-9e8d-4c7b-a6f5-e4d3c2b1a0f9 550e8400-e29b-41d4-a716-446655440001])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**ids:** `String` — Subscription IDs to delete. Repeat the query param or provide a comma-separated list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Subscriptions::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Points
<details><summary><code>client.admin.points.<a href="/lib/trophy/admin/points/client.rb">set_totals</a>(request) -> Trophy::Types::SetPointsTotalsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Set users' totals in points systems.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.set_totals(totals: [{
  user: {
    id: "user-123",
    email: "user@example.com",
    tz: "Europe/London"
  },
  system_id: "0040fe51-6bce-4b44-b0ad-bddc4e123534",
  total: 1200
}, {
  user: {
    id: "user-456"
  },
  system_id: "0040fe51-6bce-4b44-b0ad-bddc4e123534",
  total: 300
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**totals:** `Internal::Types::Array[Trophy::Admin::Points::Types::SetPointsTotalsRequestTotalsItem]` — Totals to set. Maximum 100 per request.
    
</dd>
</dl>

<dl>
<dd>

**notify:** `Internal::Types::Boolean` — Send points webhooks for the changes. Defaults to false.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Leaderboards
<details><summary><code>client.admin.leaderboards.<a href="/lib/trophy/admin/leaderboards/client.rb">list</a>() -> Internal::Types::Array[Trophy::Types::AdminLeaderboard]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List leaderboards.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.leaderboards.all
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Number of records to return.
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of records to skip from the start of the list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Leaderboards::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.leaderboards.<a href="/lib/trophy/admin/leaderboards/client.rb">create</a>(request) -> Trophy::Types::CreateLeaderboardsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create leaderboards.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.leaderboards.create(request: [{
  name: "Revenue Champions",
  key: "revenue-champions",
  status: "inactive",
  rank_by: "metric",
  metric_id: "550e8400-e29b-41d4-a716-446655440000",
  max_participants: 100,
  start: "2026-04-20",
  breakdown_attributes: ["550e8400-e29b-41d4-a716-446655440010"],
  run_unit: "month",
  run_interval: 1
}, {
  name: "Streak Legends",
  key: "streak-legends",
  status: "scheduled",
  rank_by: "streak",
  start: "2026-04-27"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::CreateLeaderboardRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Leaderboards::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.leaderboards.<a href="/lib/trophy/admin/leaderboards/client.rb">delete</a>() -> Trophy::Types::DeleteLeaderboardsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete leaderboards by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.leaderboards.delete(ids: ["ids"])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**ids:** `String` — Leaderboard IDs to delete. Repeat the query param or provide a comma-separated list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Leaderboards::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.leaderboards.<a href="/lib/trophy/admin/leaderboards/client.rb">update</a>(request) -> Trophy::Types::UpdateLeaderboardsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update leaderboards by ID. Updating `status` behaves the same as activating, scheduling, deactivating, or finishing a leaderboard in the dashboard.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.leaderboards.update(request: [{
  id: "550e8400-e29b-41d4-a716-446655440100",
  name: "Monthly Revenue Champions",
  description: "Ranked by monthly revenue",
  status: "active"
}, {
  id: "550e8400-e29b-41d4-a716-446655440101",
  status: "finished"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::UpdateLeaderboardRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Leaderboards::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.leaderboards.<a href="/lib/trophy/admin/leaderboards/client.rb">get</a>(id) -> Trophy::Types::AdminLeaderboard</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a leaderboard by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.leaderboards.get(id: "550e8400-e29b-41d4-a716-446655440100")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The UUID of the leaderboard to retrieve.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Leaderboards::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Streaks
<details><summary><code>client.admin.streaks.<a href="/lib/trophy/admin/streaks/client.rb">restore</a>(request) -> Trophy::Types::RestoreStreaksResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Restore streaks for multiple users to the maximum previously achieved streak length found within the current restore window: the last 90 days for daily streaks, weekly periods starting with the week containing the start of the current calendar year for weekly streaks, and monthly periods starting at the beginning of the previous calendar year for monthly streaks.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.streaks.restore(users: [{
  id: "user-123"
}, {
  id: "user-456"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**users:** `Internal::Types::Array[Trophy::Admin::Streaks::Types::RestoreStreaksRequestUsersItem]` — Array of users to restore streaks for. Maximum 100 users per request.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Streaks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.streaks.<a href="/lib/trophy/admin/streaks/client.rb">reset</a>(request) -> Trophy::Types::ResetStreaksResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Reset the current streak to zero for multiple users.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.streaks.reset(users: [{
  id: "user-123"
}, {
  id: "user-456"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**users:** `Internal::Types::Array[Trophy::Admin::Streaks::Types::ResetStreaksRequestUsersItem]` — Array of users to reset streaks for. Maximum 100 users per request.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Streaks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Settings
<details><summary><code>client.admin.settings.<a href="/lib/trophy/admin/settings/client.rb">get</a>() -> Trophy::Types::AdminSettings</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get branding, experimentation, aggregation and currency settings.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.settings.get
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `Trophy::Admin::Settings::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.settings.<a href="/lib/trophy/admin/settings/client.rb">update</a>(request) -> Trophy::Types::AdminSettings</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update branding, experimentation, aggregation and currency settings.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.settings.update(
  branding: {
    app_name: "Trophy",
    app_url: "https://app.example.com",
    brand_color: "#1a2b3c",
    logo: {
      url: "https://cdn.example.com/logo.png"
    }
  },
  experimentation: {
    control_ratio: 10,
    user_activation_window: 14
  },
  aggregation_period: "weekly",
  currency: "USD"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**branding:** `Trophy::Types::UpdateAdminSettingsBranding` 
    
</dd>
</dl>

<dl>
<dd>

**experimentation:** `Trophy::Types::UpdateAdminSettingsExperimentation` 
    
</dd>
</dl>

<dl>
<dd>

**aggregation_period:** `Trophy::Types::AdminAggregationPeriod` 
    
</dd>
</dl>

<dl>
<dd>

**currency:** `Trophy::Types::AdminCurrency` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Settings::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin ApplicationApiKeys
<details><summary><code>client.admin.application_api_keys.<a href="/lib/trophy/admin/application_api_keys/client.rb">create</a>(request) -> Trophy::Types::CreateApplicationKeysResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create application API keys scoped to specific users. Each key can only perform operations on behalf of the user it was created for.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.application_api_keys.create(request: [{
  user_id: "user_123"
}, {
  user_id: "user_456"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::CreateApplicationKeyRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::ApplicationApiKeys::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.application_api_keys.<a href="/lib/trophy/admin/application_api_keys/client.rb">delete</a>() -> Trophy::Types::DeleteApplicationKeysResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete application API keys by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.application_api_keys.delete(ids: ["550e8400-e29b-41d4-a716-446655440000"])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**ids:** `String` — Application API key IDs (UUIDs returned at creation time). Repeat the query param or provide a comma-separated list. Maximum 100 IDs per request.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::ApplicationApiKeys::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Environments
<details><summary><code>client.admin.environments.<a href="/lib/trophy/admin/environments/client.rb">list</a>() -> Internal::Types::Array[Trophy::Types::AdminEnvironment]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List active environments.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.environments.list
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `Trophy::Admin::Environments::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Tenants
<details><summary><code>client.admin.tenants.<a href="/lib/trophy/admin/tenants/client.rb">list</a>() -> Internal::Types::Array[Trophy::Types::AdminTenant]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List tenants in the current environment.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.tenants.list(
  limit: 1,
  skip: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Number of records to return.
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of records to skip from the start of the list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Tenants::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.tenants.<a href="/lib/trophy/admin/tenants/client.rb">create</a>(request) -> Trophy::Types::CreateTenantsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create tenants.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.tenants.create(request: [{
  customer_id: "customer_12345",
  name: "Acme Corp"
}, {
  customer_id: "customer_67890",
  name: "Globex Inc"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::CreateTenantRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Tenants::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.tenants.<a href="/lib/trophy/admin/tenants/client.rb">delete</a>() -> Trophy::Types::DeleteTenantsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete tenants by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.tenants.delete(ids: %w[550e8400-e29b-41d4-a716-446655440000 550e8400-e29b-41d4-a716-446655440001])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**ids:** `String` — Tenant IDs to delete. Repeat the query param or provide a comma-separated list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Tenants::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.tenants.<a href="/lib/trophy/admin/tenants/client.rb">update</a>(request) -> Trophy::Types::UpdateTenantsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update tenants by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.tenants.update(request: [{
  id: "550e8400-e29b-41d4-a716-446655440000",
  name: "Acme Corporation"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::UpdateTenantRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Tenants::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.tenants.<a href="/lib/trophy/admin/tenants/client.rb">get</a>(id) -> Trophy::Types::AdminTenant</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a tenant by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.tenants.get(id: "550e8400-e29b-41d4-a716-446655440000")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The UUID of the tenant to retrieve.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Tenants::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Points Systems
<details><summary><code>client.admin.points.systems.<a href="/lib/trophy/admin/points/systems/client.rb">list</a>() -> Internal::Types::Array[Trophy::Types::AdminPointsSystem]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List points systems.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.systems.list(
  limit: 1,
  skip: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Number of records to return.
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of records to skip from the start of the list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Systems::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.systems.<a href="/lib/trophy/admin/points/systems/client.rb">create</a>(request) -> Trophy::Types::CreatePointsSystemsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create points systems. Optionally include sub-entities (levels, boosts, triggers) in each system payload to create them alongside the system.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.systems.create(request: [{
  name: "XP",
  key: "xp",
  description: "Experience points",
  levels: [{
    name: "Bronze",
    key: "bronze",
    points: 100
  }, {
    name: "Silver",
    key: "silver",
    points: 500
  }]
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::CreatePointsSystemRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Systems::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.systems.<a href="/lib/trophy/admin/points/systems/client.rb">delete</a>() -> Trophy::Types::DeletePointsSystemsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete points systems by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.systems.delete(ids: ["550e8400-e29b-41d4-a716-446655440000"])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**ids:** `String` — The IDs of the points systems to delete.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Systems::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.systems.<a href="/lib/trophy/admin/points/systems/client.rb">update</a>(request) -> Trophy::Types::UpdatePointsSystemsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update points systems by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.systems.update(request: [{
  id: "550e8400-e29b-41d4-a716-446655440000",
  name: "New Name"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::UpdatePointsSystemRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Systems::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.systems.<a href="/lib/trophy/admin/points/systems/client.rb">get</a>(id) -> Trophy::Types::AdminPointsSystem</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a points system by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.systems.get(id: "550e8400-e29b-41d4-a716-446655440000")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The ID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Systems::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Points Boosts
<details><summary><code>client.admin.points.boosts.<a href="/lib/trophy/admin/points/boosts/client.rb">list</a>(system_id) -> Internal::Types::Array[Trophy::Types::AdminPointsBoost]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List points boosts for a system.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.boosts.list(
  system_id: "550e8400-e29b-41d4-a716-446655440000",
  limit: 1,
  skip: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**system_id:** `String` — The UUID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Maximum number of results to return (1-100, default 10).
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of results to skip for pagination (default 0).
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Boosts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.boosts.<a href="/lib/trophy/admin/points/boosts/client.rb">create</a>(system_id, request) -> Trophy::Types::CreatePointsBoostsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create points boosts.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.boosts.create(
  system_id: "550e8400-e29b-41d4-a716-446655440000",
  request: [{
    user_id: "user-123",
    name: "Double XP Weekend",
    start: "2024-01-01",
    end_: "2024-01-03",
    multiplier: 2
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**system_id:** `String` — The UUID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::CreatePointsBoostRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Boosts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.boosts.<a href="/lib/trophy/admin/points/boosts/client.rb">delete</a>(system_id) -> Trophy::Types::DeletePointsBoostsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete multiple points boosts by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.boosts.delete(
  system_id: "550e8400-e29b-41d4-a716-446655440000",
  ids: ["ids"]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**system_id:** `String` — The UUID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**ids:** `String` — A list of up to 100 boost IDs.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Boosts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.boosts.<a href="/lib/trophy/admin/points/boosts/client.rb">update</a>(system_id, request) -> Trophy::Types::PatchPointsBoostsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update multiple points boosts.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.boosts.update(
  system_id: "550e8400-e29b-41d4-a716-446655440000",
  request: [{
    id: "550e8400-e29b-41d4-a716-446655440000",
    name: "Updated Boost Name",
    multiplier: 3
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**system_id:** `String` — The UUID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::PatchPointsBoostsRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Boosts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.boosts.<a href="/lib/trophy/admin/points/boosts/client.rb">get</a>(system_id, id) -> Trophy::Types::AdminPointsBoost</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a single points boost by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.boosts.get(
  system_id: "550e8400-e29b-41d4-a716-446655440000",
  id: "660f9500-f30c-42e5-b827-557766550001"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**system_id:** `String` — The UUID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**id:** `String` — The UUID of the points boost.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Boosts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Points Levels
<details><summary><code>client.admin.points.levels.<a href="/lib/trophy/admin/points/levels/client.rb">list</a>(system_id) -> Internal::Types::Array[Trophy::Types::AdminPointsLevel]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List points levels for a system.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.levels.list(
  system_id: "550e8400-e29b-41d4-a716-446655440000",
  limit: 1,
  skip: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**system_id:** `String` — The UUID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Number of records to return.
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of records to skip from the start of the list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Levels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.levels.<a href="/lib/trophy/admin/points/levels/client.rb">create</a>(system_id, request) -> Trophy::Types::CreatePointsLevelsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create points levels.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.levels.create(
  system_id: "550e8400-e29b-41d4-a716-446655440000",
  request: [{
    name: "Bronze",
    key: "bronze",
    points: 100
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**system_id:** `String` — The UUID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::CreatePointsLevelRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Levels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.levels.<a href="/lib/trophy/admin/points/levels/client.rb">delete</a>(system_id) -> Trophy::Types::DeletePointsLevelsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete multiple points levels by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.levels.delete(
  system_id: "550e8400-e29b-41d4-a716-446655440000",
  ids: ["ids"]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**system_id:** `String` — The UUID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**ids:** `String` — Comma-separated list of level UUIDs to delete.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Levels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.levels.<a href="/lib/trophy/admin/points/levels/client.rb">update</a>(system_id, request) -> Trophy::Types::PatchPointsLevelsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update multiple points levels. Each item must include an ID. `key` cannot be changed.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.levels.update(
  system_id: "550e8400-e29b-41d4-a716-446655440000",
  request: [{
    id: "550e8400-e29b-41d4-a716-446655440000"
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**system_id:** `String` — The UUID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::PatchPointsLevelsRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Levels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.levels.<a href="/lib/trophy/admin/points/levels/client.rb">get</a>(system_id, id) -> Trophy::Types::AdminPointsLevel</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a single points level by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.levels.get(
  system_id: "550e8400-e29b-41d4-a716-446655440000",
  id: "660f9500-f30c-42e5-b827-557766550001"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**system_id:** `String` — The UUID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**id:** `String` — The UUID of the points level.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Levels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Points Triggers
<details><summary><code>client.admin.points.triggers.<a href="/lib/trophy/admin/points/triggers/client.rb">list</a>(system_id) -> Internal::Types::Array[Trophy::Types::AdminPointsTrigger]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List points triggers for a system.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.triggers.list(
  system_id: "550e8400-e29b-41d4-a716-446655440000",
  limit: 1,
  skip: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**system_id:** `String` — The UUID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Maximum number of results to return (1-100, default 10).
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of results to skip for pagination (default 0).
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Triggers::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.triggers.<a href="/lib/trophy/admin/points/triggers/client.rb">create</a>(system_id, request) -> Trophy::Types::CreatePointsTriggersResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create points triggers in bulk.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.triggers.create(
  system_id: "550e8400-e29b-41d4-a716-446655440000",
  request: [{
    type: "metric",
    points: 10
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**system_id:** `String` — The UUID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::CreatePointsTriggerRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Triggers::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.triggers.<a href="/lib/trophy/admin/points/triggers/client.rb">delete</a>(system_id) -> Trophy::Types::DeletePointsTriggersResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete points triggers by ID. Maximum 100 trigger IDs per request.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.triggers.delete(
  system_id: "550e8400-e29b-41d4-a716-446655440000",
  ids: ["550e8400-e29b-41d4-a716-446655440000"]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**system_id:** `String` — The UUID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**ids:** `String` — Trigger IDs to delete. Can be repeated or comma-separated.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Triggers::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.triggers.<a href="/lib/trophy/admin/points/triggers/client.rb">update</a>(system_id, request) -> Trophy::Types::PatchPointsTriggersResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update points triggers in bulk. Maximum 100 triggers per request. Only provided fields are updated; omitted fields are preserved.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.triggers.update(
  system_id: "550e8400-e29b-41d4-a716-446655440000",
  request: [{
    id: "id"
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**system_id:** `String` — The UUID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::PatchPointsTriggersRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Triggers::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.points.triggers.<a href="/lib/trophy/admin/points/triggers/client.rb">get</a>(system_id, id) -> Trophy::Types::AdminPointsTrigger</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a single points trigger by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.points.triggers.get(
  system_id: "550e8400-e29b-41d4-a716-446655440000",
  id: "660f9500-f30c-42e5-b827-557766550001"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**system_id:** `String` — The UUID of the points system.
    
</dd>
</dl>

<dl>
<dd>

**id:** `String` — The UUID of the points trigger.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Points::Triggers::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Rewards Triggers
<details><summary><code>client.admin.rewards.triggers.<a href="/lib/trophy/admin/rewards/triggers/client.rb">list</a>(reward_id) -> Internal::Types::Array[Trophy::Types::AdminRewardTrigger]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List triggers for a reward. Active triggers are listed first.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.rewards.triggers.list(
  reward_id: "550e8400-e29b-41d4-a716-446655440000",
  limit: 1,
  skip: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**reward_id:** `String` — The UUID of the reward.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Maximum number of results to return (1-100, default 10).
    
</dd>
</dl>

<dl>
<dd>

**skip:** `Integer` — Number of results to skip for pagination (default 0).
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Rewards::Triggers::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.rewards.triggers.<a href="/lib/trophy/admin/rewards/triggers/client.rb">create</a>(reward_id, request) -> Trophy::Types::CreateRewardTriggersResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create reward triggers in bulk. Maximum 100 triggers per request.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.rewards.triggers.create(
  reward_id: "550e8400-e29b-41d4-a716-446655440000",
  request: [{
    type: "metric",
    metric_id: "990c2800-c63f-45b8-e15a-88aa99880004",
    metric_threshold: 10
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**reward_id:** `String` — The UUID of the reward.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::CreateRewardTriggerRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Rewards::Triggers::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.rewards.triggers.<a href="/lib/trophy/admin/rewards/triggers/client.rb">delete</a>(reward_id) -> Trophy::Types::DeleteRewardTriggersResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete reward triggers by ID. Maximum 100 trigger IDs per request. A reward with no triggers is not awarded until a trigger is added.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.rewards.triggers.delete(
  reward_id: "550e8400-e29b-41d4-a716-446655440000",
  ids: ["880b1700-b52e-44a7-d049-779988770003"]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**reward_id:** `String` — The UUID of the reward.
    
</dd>
</dl>

<dl>
<dd>

**ids:** `String` — Trigger IDs to delete. Can be repeated or comma-separated.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Rewards::Triggers::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.rewards.triggers.<a href="/lib/trophy/admin/rewards/triggers/client.rb">update</a>(reward_id, request) -> Trophy::Types::UpdateRewardTriggersResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update reward triggers in bulk. Maximum 100 triggers per request. Only provided fields are updated; omitted fields are preserved. A trigger keeps its ID when its criteria change.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.rewards.triggers.update(
  reward_id: "550e8400-e29b-41d4-a716-446655440000",
  request: [{
    id: "880b1700-b52e-44a7-d049-779988770003",
    status: "active"
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**reward_id:** `String` — The UUID of the reward.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Array[Trophy::Types::UpdateRewardTriggersRequestItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Rewards::Triggers::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.rewards.triggers.<a href="/lib/trophy/admin/rewards/triggers/client.rb">get</a>(reward_id, id) -> Trophy::Types::AdminRewardTrigger</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a single reward trigger by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.rewards.triggers.get(
  reward_id: "550e8400-e29b-41d4-a716-446655440000",
  id: "880b1700-b52e-44a7-d049-779988770003"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**reward_id:** `String` — The UUID of the reward.
    
</dd>
</dl>

<dl>
<dd>

**id:** `String` — The UUID of the reward trigger.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Rewards::Triggers::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Streaks Freezes
<details><summary><code>client.admin.streaks.freezes.<a href="/lib/trophy/admin/streaks/freezes/client.rb">create</a>(request) -> Trophy::Types::CreateStreakFreezesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create streak freezes for multiple users.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.streaks.freezes.create(freezes: [{
  user_id: "user-123"
}, {
  user_id: "user-456"
}, {
  user_id: "user-123"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**freezes:** `Internal::Types::Array[Trophy::Admin::Streaks::Freezes::Types::CreateStreakFreezesRequestFreezesItem]` — Array of freezes to create. Maximum 100 freezes per request.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Streaks::Freezes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Streaks Pauses
<details><summary><code>client.admin.streaks.pauses.<a href="/lib/trophy/admin/streaks/pauses/client.rb">create</a>(request) -> Trophy::Types::CreateStreakPausesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create streak pauses for multiple users. A pause covers a specific date range and maintains the user's streak length during that range instead of ending the streak. Start dates in the past are rejected.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.streaks.pauses.create(pauses: [{
  user_id: "user-123",
  start: "2026-08-20",
  end_: "2026-08-27"
}, {
  user_id: "user-456",
  start: "2026-09-01",
  end_: "2026-09-07"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pauses:** `Internal::Types::Array[Trophy::Admin::Streaks::Pauses::Types::CreateStreakPausesRequestPausesItem]` — Array of pauses to create. Maximum 100 pauses per request.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Streaks::Pauses::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.streaks.pauses.<a href="/lib/trophy/admin/streaks/pauses/client.rb">delete</a>() -> Trophy::Types::DeleteStreakPausesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete streak pauses by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.streaks.pauses.delete(ids: %w[550e8400-e29b-41d4-a716-446655440000 550e8400-e29b-41d4-a716-446655440001])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**ids:** `String` — Streak pause IDs to delete. Repeat the query param or provide a comma-separated list.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Streaks::Pauses::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Admin Streaks Settings
<details><summary><code>client.admin.streaks.settings.<a href="/lib/trophy/admin/streaks/settings/client.rb">get</a>() -> Trophy::Types::StreakSettings</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the organization's streak configuration.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.streaks.settings.get
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `Trophy::Admin::Streaks::Settings::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.admin.streaks.settings.<a href="/lib/trophy/admin/streaks/settings/client.rb">update</a>(request) -> Trophy::Types::StreakSettings</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update the organization's streak configuration.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.admin.streaks.settings.update(
  frequency: "daily",
  evaluation_mode: "OR",
  customization_enabled: true,
  days_off: [0, 6],
  metrics: [{
    key: "words-written",
    threshold: 500
  }],
  freezes: {
    start_count: 1,
    max_count: 2,
    auto_earn_interval: 7,
    auto_earn_amount: 1
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**frequency:** `Trophy::Types::AdminStreakFrequency` 
    
</dd>
</dl>

<dl>
<dd>

**evaluation_mode:** `Trophy::Types::AdminStreakEvaluationMode` 
    
</dd>
</dl>

<dl>
<dd>

**customization_enabled:** `Internal::Types::Boolean` — Whether users can override streak evaluation mode, metric thresholds, and days off via preferences.
    
</dd>
</dl>

<dl>
<dd>

**days_off:** `Internal::Types::Array[Integer]` — Days of the week that do not count toward the daily streak. A non-empty array is only allowed when the resulting frequency is `daily`. Changing frequency away from `daily` clears stored days off even when this field is omitted.
    
</dd>
</dl>

<dl>
<dd>

**metrics:** `Internal::Types::Array[Trophy::Types::StreakSettingsMetric]` — Replacement list of streak metrics. Keys must be unique and must exist on the organization.
    
</dd>
</dl>

<dl>
<dd>

**freezes:** `Trophy::Types::UpdateStreakSettingsFreezes` — Replacement freeze configuration, or `null` to disable freezes.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Trophy::Admin::Streaks::Settings::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

