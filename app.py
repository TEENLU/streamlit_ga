import streamlit as st
import streamlit.components.v1 as components

st.set_page_config(page_title="GA Test App", page_icon="📊")

st.title("Google Analytics Test Application")
st.write("This is a simple Streamlit app to test GA integration")

# Test button - will send GA event
if st.button("Click to Test GA Event"):
    st.success("Button clicked!")
    
    # Send custom event to GA
    components.html(f"""
    <script>
    window.parent.postMessage({{
        type: 'ga_event',
        event_name: 'button_click',
        event_category: 'engagement',
        event_label: 'test_button'
    }}, '*');
    </script>
    """, height=0)

# Another test feature
st.subheader("Feature Test Area")
user_input = st.text_input("Enter some text:")

if user_input:
    st.write(f"You entered: {user_input}")
    
    # Send input event
    components.html(f"""
    <script>
    window.parent.postMessage({{
        type: 'ga_event',
        event_name: 'text_input',
        event_category: 'user_interaction',
        event_label: 'text_field'
    }}, '*');
    </script>
    """, height=0)

# Selectbox test
option = st.selectbox("Choose an option:", ["Option 1", "Option 2", "Option 3"])

if option:
    st.write(f"You selected: {option}")
    
    # Send selection event
    components.html(f"""
    <script>
    window.parent.postMessage({{
        type: 'ga_event',
        event_name: 'option_select',
        event_category: 'user_choice',
        event_label: '{option}'
    }}, '*');
    </script>
    """, height=0)

st.markdown("---")
st.info("💡 Each interaction sends an event to Google Analytics")
