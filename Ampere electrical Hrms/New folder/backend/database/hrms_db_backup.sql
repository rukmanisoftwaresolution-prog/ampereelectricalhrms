--
-- PostgreSQL database dump
--

-- Dumped from database version 16.4
-- Dumped by pg_dump version 16.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS ONLY public.user_roles DROP CONSTRAINT IF EXISTS user_roles_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.user_roles DROP CONSTRAINT IF EXISTS user_roles_role_id_fkey;
ALTER TABLE IF EXISTS ONLY public.role_permissions DROP CONSTRAINT IF EXISTS role_permissions_role_id_fkey;
ALTER TABLE IF EXISTS ONLY public.role_permissions DROP CONSTRAINT IF EXISTS role_permissions_permission_id_fkey;
ALTER TABLE IF EXISTS ONLY public.employee_status_history DROP CONSTRAINT IF EXISTS fkhlbq783305dad4jvun8xudjw9;
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS employees_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS employees_reporting_manager_id_fkey;
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS employees_org_id_fkey;
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS employees_designation_id_fkey;
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS employees_department_id_fkey;
ALTER TABLE IF EXISTS ONLY public.employee_documents DROP CONSTRAINT IF EXISTS employee_documents_employee_id_fkey;
ALTER TABLE IF EXISTS ONLY public.designations DROP CONSTRAINT IF EXISTS designations_org_id_fkey;
ALTER TABLE IF EXISTS ONLY public.departments DROP CONSTRAINT IF EXISTS departments_parent_department_id_fkey;
ALTER TABLE IF EXISTS ONLY public.departments DROP CONSTRAINT IF EXISTS departments_org_id_fkey;
DROP INDEX IF EXISTS public.idx_users_phone;
DROP INDEX IF EXISTS public.idx_users_employee_code;
DROP INDEX IF EXISTS public.idx_users_email;
DROP INDEX IF EXISTS public.idx_travel_emp;
DROP INDEX IF EXISTS public.idx_ticket_status;
DROP INDEX IF EXISTS public.idx_ticket_comment_ticket;
DROP INDEX IF EXISTS public.idx_ticket_assignee;
DROP INDEX IF EXISTS public.idx_status_history_employee;
DROP INDEX IF EXISTS public.idx_salary_emp;
DROP INDEX IF EXISTS public.idx_review_emp;
DROP INDEX IF EXISTS public.idx_refresh_token;
DROP INDEX IF EXISTS public.idx_payslip_emp;
DROP INDEX IF EXISTS public.idx_partner_kind;
DROP INDEX IF EXISTS public.idx_offer_candidate;
DROP INDEX IF EXISTS public.idx_login_history_user;
DROP INDEX IF EXISTS public.idx_leave_req_status;
DROP INDEX IF EXISTS public.idx_leave_req_emp;
DROP INDEX IF EXISTS public.idx_inventory_code;
DROP INDEX IF EXISTS public.idx_inv_tx_item;
DROP INDEX IF EXISTS public.idx_inv_tx_employee;
DROP INDEX IF EXISTS public.idx_goal_emp;
DROP INDEX IF EXISTS public.idx_fnf_emp;
DROP INDEX IF EXISTS public.idx_employee_status;
DROP INDEX IF EXISTS public.idx_employee_dept;
DROP INDEX IF EXISTS public.idx_employee_code;
DROP INDEX IF EXISTS public.idx_emp_doc_employee;
DROP INDEX IF EXISTS public.idx_device_emp;
DROP INDEX IF EXISTS public.idx_client_invoice_date;
DROP INDEX IF EXISTS public.idx_claim_status;
DROP INDEX IF EXISTS public.idx_claim_emp;
DROP INDEX IF EXISTS public.idx_claim_attachment_claim;
DROP INDEX IF EXISTS public.idx_candidate_status;
DROP INDEX IF EXISTS public.idx_candidate_email;
DROP INDEX IF EXISTS public.idx_cand_verif_candidate;
DROP INDEX IF EXISTS public.idx_attendance_emp;
DROP INDEX IF EXISTS public.idx_attendance_date;
DROP INDEX IF EXISTS public.idx_asset_tag;
DROP INDEX IF EXISTS public.idx_asset_event_employee;
DROP INDEX IF EXISTS public.idx_asset_event_asset;
DROP INDEX IF EXISTS public.idx_asset_assignee;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_phone_number_key;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_employee_code_key;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_email_key;
ALTER TABLE IF EXISTS ONLY public.user_roles DROP CONSTRAINT IF EXISTS user_roles_pkey;
ALTER TABLE IF EXISTS ONLY public.timesheets DROP CONSTRAINT IF EXISTS uq_timesheet_emp_week;
ALTER TABLE IF EXISTS ONLY public.payslips DROP CONSTRAINT IF EXISTS uq_payslip;
ALTER TABLE IF EXISTS ONLY public.payroll_runs DROP CONSTRAINT IF EXISTS uq_payroll_run;
ALTER TABLE IF EXISTS ONLY public.leave_balances DROP CONSTRAINT IF EXISTS uq_leave_balance;
ALTER TABLE IF EXISTS ONLY public.holidays DROP CONSTRAINT IF EXISTS uq_holiday_date;
ALTER TABLE IF EXISTS ONLY public.attendance DROP CONSTRAINT IF EXISTS uq_attendance_emp_date;
ALTER TABLE IF EXISTS ONLY public.designations DROP CONSTRAINT IF EXISTS ukr4obphll11nrywjrkj1lqf9p3;
ALTER TABLE IF EXISTS ONLY public.departments DROP CONSTRAINT IF EXISTS ukewebvhp63g6orf7t5u3mvcpnu;
ALTER TABLE IF EXISTS ONLY public.claim_attachments DROP CONSTRAINT IF EXISTS uk_qs7yixsi1hla8haj867v2qpu8;
ALTER TABLE IF EXISTS ONLY public.tickets DROP CONSTRAINT IF EXISTS uk_k466s0sgehtr5h6hifxp23dt;
ALTER TABLE IF EXISTS ONLY public.business_partners DROP CONSTRAINT IF EXISTS uk_hcfem16q9637ob97oevk6ssy1;
ALTER TABLE IF EXISTS ONLY public.shifts DROP CONSTRAINT IF EXISTS uk_gfu9ryi8c4s0xx7cteo4d562a;
ALTER TABLE IF EXISTS ONLY public.inventory_items DROP CONSTRAINT IF EXISTS uk_cbvla1feqc1nmsbulltjgfuge;
ALTER TABLE IF EXISTS ONLY public.leave_types DROP CONSTRAINT IF EXISTS uk_c7knnvg6a1wkmt3f2gciae83e;
ALTER TABLE IF EXISTS ONLY public.assets DROP CONSTRAINT IF EXISTS uk_7oxxmnqjv684kldj3mxdhbpf9;
ALTER TABLE IF EXISTS ONLY public.client_invoices DROP CONSTRAINT IF EXISTS uk_5tj8um6i3el6el01ivh6tyrt7;
ALTER TABLE IF EXISTS ONLY public.sub_locations DROP CONSTRAINT IF EXISTS uk6tly7lcoetihao801uad225fj;
ALTER TABLE IF EXISTS ONLY public.locations DROP CONSTRAINT IF EXISTS uk6hqs5es015e40p55e787baus5;
ALTER TABLE IF EXISTS ONLY public.travel_requests DROP CONSTRAINT IF EXISTS travel_requests_pkey;
ALTER TABLE IF EXISTS ONLY public.timesheets DROP CONSTRAINT IF EXISTS timesheets_pkey;
ALTER TABLE IF EXISTS ONLY public.tickets DROP CONSTRAINT IF EXISTS tickets_pkey;
ALTER TABLE IF EXISTS ONLY public.ticket_comments DROP CONSTRAINT IF EXISTS ticket_comments_pkey;
ALTER TABLE IF EXISTS ONLY public.sub_locations DROP CONSTRAINT IF EXISTS sub_locations_pkey;
ALTER TABLE IF EXISTS ONLY public.shifts DROP CONSTRAINT IF EXISTS shifts_pkey;
ALTER TABLE IF EXISTS ONLY public.salary_structures DROP CONSTRAINT IF EXISTS salary_structures_pkey;
ALTER TABLE IF EXISTS ONLY public.roles DROP CONSTRAINT IF EXISTS roles_pkey;
ALTER TABLE IF EXISTS ONLY public.roles DROP CONSTRAINT IF EXISTS roles_name_key;
ALTER TABLE IF EXISTS ONLY public.role_permissions DROP CONSTRAINT IF EXISTS role_permissions_pkey;
ALTER TABLE IF EXISTS ONLY public.refresh_tokens DROP CONSTRAINT IF EXISTS refresh_tokens_token_key;
ALTER TABLE IF EXISTS ONLY public.refresh_tokens DROP CONSTRAINT IF EXISTS refresh_tokens_pkey;
ALTER TABLE IF EXISTS ONLY public.permissions DROP CONSTRAINT IF EXISTS permissions_pkey;
ALTER TABLE IF EXISTS ONLY public.permissions DROP CONSTRAINT IF EXISTS permissions_code_key;
ALTER TABLE IF EXISTS ONLY public.performance_reviews DROP CONSTRAINT IF EXISTS performance_reviews_pkey;
ALTER TABLE IF EXISTS ONLY public.payslips DROP CONSTRAINT IF EXISTS payslips_pkey;
ALTER TABLE IF EXISTS ONLY public.payroll_runs DROP CONSTRAINT IF EXISTS payroll_runs_pkey;
ALTER TABLE IF EXISTS ONLY public.organizations DROP CONSTRAINT IF EXISTS organizations_pkey;
ALTER TABLE IF EXISTS ONLY public.organizations DROP CONSTRAINT IF EXISTS organizations_code_key;
ALTER TABLE IF EXISTS ONLY public.offers DROP CONSTRAINT IF EXISTS offers_pkey;
ALTER TABLE IF EXISTS ONLY public.login_history DROP CONSTRAINT IF EXISTS login_history_pkey;
ALTER TABLE IF EXISTS ONLY public.locations DROP CONSTRAINT IF EXISTS locations_pkey;
ALTER TABLE IF EXISTS ONLY public.leave_types DROP CONSTRAINT IF EXISTS leave_types_pkey;
ALTER TABLE IF EXISTS ONLY public.leave_requests DROP CONSTRAINT IF EXISTS leave_requests_pkey;
ALTER TABLE IF EXISTS ONLY public.leave_balances DROP CONSTRAINT IF EXISTS leave_balances_pkey;
ALTER TABLE IF EXISTS ONLY public.invoice_sequences DROP CONSTRAINT IF EXISTS invoice_sequences_pkey;
ALTER TABLE IF EXISTS ONLY public.inventory_transactions DROP CONSTRAINT IF EXISTS inventory_transactions_pkey;
ALTER TABLE IF EXISTS ONLY public.inventory_items DROP CONSTRAINT IF EXISTS inventory_items_pkey;
ALTER TABLE IF EXISTS ONLY public.holidays DROP CONSTRAINT IF EXISTS holidays_pkey;
ALTER TABLE IF EXISTS ONLY public.goals DROP CONSTRAINT IF EXISTS goals_pkey;
ALTER TABLE IF EXISTS ONLY public.geo_fences DROP CONSTRAINT IF EXISTS geo_fences_pkey;
ALTER TABLE IF EXISTS ONLY public.full_final_settlements DROP CONSTRAINT IF EXISTS full_final_settlements_pkey;
ALTER TABLE IF EXISTS ONLY public.faqs DROP CONSTRAINT IF EXISTS faqs_pkey;
ALTER TABLE IF EXISTS ONLY public.expense_claims DROP CONSTRAINT IF EXISTS expense_claims_pkey;
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS employees_user_id_key;
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS employees_pkey;
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS employees_employee_code_key;
ALTER TABLE IF EXISTS ONLY public.employee_status_history DROP CONSTRAINT IF EXISTS employee_status_history_pkey;
ALTER TABLE IF EXISTS ONLY public.employee_documents DROP CONSTRAINT IF EXISTS employee_documents_pkey;
ALTER TABLE IF EXISTS ONLY public.device_bindings DROP CONSTRAINT IF EXISTS device_bindings_pkey;
ALTER TABLE IF EXISTS ONLY public.designations DROP CONSTRAINT IF EXISTS designations_pkey;
ALTER TABLE IF EXISTS ONLY public.designations DROP CONSTRAINT IF EXISTS designations_org_id_code_key;
ALTER TABLE IF EXISTS ONLY public.departments DROP CONSTRAINT IF EXISTS departments_pkey;
ALTER TABLE IF EXISTS ONLY public.departments DROP CONSTRAINT IF EXISTS departments_org_id_code_key;
ALTER TABLE IF EXISTS ONLY public.company_profile DROP CONSTRAINT IF EXISTS company_profile_pkey;
ALTER TABLE IF EXISTS ONLY public.client_invoices DROP CONSTRAINT IF EXISTS client_invoices_pkey;
ALTER TABLE IF EXISTS ONLY public.claim_attachments DROP CONSTRAINT IF EXISTS claim_attachments_pkey;
ALTER TABLE IF EXISTS ONLY public.candidates DROP CONSTRAINT IF EXISTS candidates_pkey;
ALTER TABLE IF EXISTS ONLY public.candidate_verifications DROP CONSTRAINT IF EXISTS candidate_verifications_pkey;
ALTER TABLE IF EXISTS ONLY public.business_partners DROP CONSTRAINT IF EXISTS business_partners_pkey;
ALTER TABLE IF EXISTS ONLY public.attendance DROP CONSTRAINT IF EXISTS attendance_pkey;
ALTER TABLE IF EXISTS ONLY public.assets DROP CONSTRAINT IF EXISTS assets_pkey;
ALTER TABLE IF EXISTS ONLY public.asset_events DROP CONSTRAINT IF EXISTS asset_events_pkey;
ALTER TABLE IF EXISTS public.users ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.travel_requests ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.timesheets ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.tickets ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.ticket_comments ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.sub_locations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.shifts ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.salary_structures ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.roles ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.refresh_tokens ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.permissions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.performance_reviews ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.payslips ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.payroll_runs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.organizations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.offers ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.login_history ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.locations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.leave_types ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.leave_requests ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.leave_balances ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.inventory_transactions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.inventory_items ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.holidays ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.goals ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.geo_fences ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.full_final_settlements ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.faqs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.expense_claims ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.employees ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.employee_status_history ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.employee_documents ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.device_bindings ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.designations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.departments ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.client_invoices ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.claim_attachments ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.candidates ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.candidate_verifications ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.business_partners ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.attendance ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.assets ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.asset_events ALTER COLUMN id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.users_id_seq;
DROP TABLE IF EXISTS public.users;
DROP TABLE IF EXISTS public.user_roles;
DROP SEQUENCE IF EXISTS public.travel_requests_id_seq;
DROP TABLE IF EXISTS public.travel_requests;
DROP SEQUENCE IF EXISTS public.timesheets_id_seq;
DROP TABLE IF EXISTS public.timesheets;
DROP SEQUENCE IF EXISTS public.tickets_id_seq;
DROP TABLE IF EXISTS public.tickets;
DROP SEQUENCE IF EXISTS public.ticket_comments_id_seq;
DROP TABLE IF EXISTS public.ticket_comments;
DROP SEQUENCE IF EXISTS public.sub_locations_id_seq;
DROP TABLE IF EXISTS public.sub_locations;
DROP SEQUENCE IF EXISTS public.shifts_id_seq;
DROP TABLE IF EXISTS public.shifts;
DROP SEQUENCE IF EXISTS public.salary_structures_id_seq;
DROP TABLE IF EXISTS public.salary_structures;
DROP SEQUENCE IF EXISTS public.roles_id_seq;
DROP TABLE IF EXISTS public.roles;
DROP TABLE IF EXISTS public.role_permissions;
DROP SEQUENCE IF EXISTS public.refresh_tokens_id_seq;
DROP TABLE IF EXISTS public.refresh_tokens;
DROP SEQUENCE IF EXISTS public.permissions_id_seq;
DROP TABLE IF EXISTS public.permissions;
DROP SEQUENCE IF EXISTS public.performance_reviews_id_seq;
DROP TABLE IF EXISTS public.performance_reviews;
DROP SEQUENCE IF EXISTS public.payslips_id_seq;
DROP TABLE IF EXISTS public.payslips;
DROP SEQUENCE IF EXISTS public.payroll_runs_id_seq;
DROP TABLE IF EXISTS public.payroll_runs;
DROP SEQUENCE IF EXISTS public.organizations_id_seq;
DROP TABLE IF EXISTS public.organizations;
DROP SEQUENCE IF EXISTS public.offers_id_seq;
DROP TABLE IF EXISTS public.offers;
DROP SEQUENCE IF EXISTS public.login_history_id_seq;
DROP TABLE IF EXISTS public.login_history;
DROP SEQUENCE IF EXISTS public.locations_id_seq;
DROP TABLE IF EXISTS public.locations;
DROP SEQUENCE IF EXISTS public.leave_types_id_seq;
DROP TABLE IF EXISTS public.leave_types;
DROP SEQUENCE IF EXISTS public.leave_requests_id_seq;
DROP TABLE IF EXISTS public.leave_requests;
DROP SEQUENCE IF EXISTS public.leave_balances_id_seq;
DROP TABLE IF EXISTS public.leave_balances;
DROP TABLE IF EXISTS public.invoice_sequences;
DROP SEQUENCE IF EXISTS public.inventory_transactions_id_seq;
DROP TABLE IF EXISTS public.inventory_transactions;
DROP SEQUENCE IF EXISTS public.inventory_items_id_seq;
DROP TABLE IF EXISTS public.inventory_items;
DROP SEQUENCE IF EXISTS public.holidays_id_seq;
DROP TABLE IF EXISTS public.holidays;
DROP SEQUENCE IF EXISTS public.goals_id_seq;
DROP TABLE IF EXISTS public.goals;
DROP SEQUENCE IF EXISTS public.geo_fences_id_seq;
DROP TABLE IF EXISTS public.geo_fences;
DROP SEQUENCE IF EXISTS public.full_final_settlements_id_seq;
DROP TABLE IF EXISTS public.full_final_settlements;
DROP SEQUENCE IF EXISTS public.faqs_id_seq;
DROP TABLE IF EXISTS public.faqs;
DROP SEQUENCE IF EXISTS public.expense_claims_id_seq;
DROP TABLE IF EXISTS public.expense_claims;
DROP SEQUENCE IF EXISTS public.employees_id_seq;
DROP TABLE IF EXISTS public.employees;
DROP SEQUENCE IF EXISTS public.employee_status_history_id_seq;
DROP TABLE IF EXISTS public.employee_status_history;
DROP SEQUENCE IF EXISTS public.employee_documents_id_seq;
DROP TABLE IF EXISTS public.employee_documents;
DROP SEQUENCE IF EXISTS public.employee_code_seq;
DROP SEQUENCE IF EXISTS public.device_bindings_id_seq;
DROP TABLE IF EXISTS public.device_bindings;
DROP SEQUENCE IF EXISTS public.designations_id_seq;
DROP TABLE IF EXISTS public.designations;
DROP SEQUENCE IF EXISTS public.departments_id_seq;
DROP TABLE IF EXISTS public.departments;
DROP TABLE IF EXISTS public.company_profile;
DROP SEQUENCE IF EXISTS public.client_invoices_id_seq;
DROP TABLE IF EXISTS public.client_invoices;
DROP SEQUENCE IF EXISTS public.claim_attachments_id_seq;
DROP TABLE IF EXISTS public.claim_attachments;
DROP SEQUENCE IF EXISTS public.candidates_id_seq;
DROP TABLE IF EXISTS public.candidates;
DROP SEQUENCE IF EXISTS public.candidate_verifications_id_seq;
DROP TABLE IF EXISTS public.candidate_verifications;
DROP SEQUENCE IF EXISTS public.business_partners_id_seq;
DROP TABLE IF EXISTS public.business_partners;
DROP SEQUENCE IF EXISTS public.attendance_id_seq;
DROP TABLE IF EXISTS public.attendance;
DROP SEQUENCE IF EXISTS public.assets_id_seq;
DROP TABLE IF EXISTS public.assets;
DROP SEQUENCE IF EXISTS public.asset_events_id_seq;
DROP TABLE IF EXISTS public.asset_events;
-- *not* dropping schema, since initdb creates it
--
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

-- *not* creating schema, since initdb creates it


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: asset_events; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.asset_events (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    asset_id bigint NOT NULL,
    item_condition character varying(20),
    employee_id bigint,
    event_date date NOT NULL,
    expected_return_on date,
    notes character varying(500),
    type character varying(20) NOT NULL
);


--
-- Name: asset_events_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asset_events_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asset_events_id_seq OWNED BY public.asset_events.id;


--
-- Name: assets; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.assets (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    asset_tag character varying(50) NOT NULL,
    asset_type character varying(30) NOT NULL,
    assigned_employee_id bigint,
    assigned_on date,
    name character varying(150) NOT NULL,
    status character varying(20) NOT NULL,
    brand character varying(100),
    item_condition character varying(20),
    expected_return_on date,
    location_id bigint,
    model character varying(100),
    notes character varying(500),
    purchase_cost numeric(14,2),
    purchase_date date,
    serial_number character varying(100),
    warranty_until date
);


--
-- Name: assets_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.assets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: assets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.assets_id_seq OWNED BY public.assets.id;


--
-- Name: attendance; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attendance (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    attendance_date date NOT NULL,
    biometric_verified boolean NOT NULL,
    device_id character varying(100),
    employee_id bigint NOT NULL,
    face_verified boolean NOT NULL,
    issues_faced character varying(2000),
    overtime_minutes integer NOT NULL,
    punch_in_at timestamp(6) with time zone,
    punch_in_lat double precision,
    punch_in_lng double precision,
    punch_out_at timestamp(6) with time zone,
    punch_out_lat double precision,
    punch_out_lng double precision,
    selfie_in_url character varying(500),
    selfie_out_url character varying(500),
    shift_id bigint,
    source character varying(20) NOT NULL,
    status character varying(20) NOT NULL,
    tasks_completed character varying(2000),
    within_geofence boolean NOT NULL,
    work_report_submitted boolean NOT NULL,
    work_summary character varying(2000),
    worked_minutes integer
);


--
-- Name: attendance_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.attendance_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attendance_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.attendance_id_seq OWNED BY public.attendance.id;


--
-- Name: business_partners; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.business_partners (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    active boolean NOT NULL,
    address_line character varying(250),
    bank_account_no character varying(30),
    bank_name character varying(100),
    category character varying(80),
    city character varying(80),
    code character varying(20) NOT NULL,
    contact_person character varying(100),
    email character varying(150),
    gstin character varying(15),
    ifsc_code character varying(15),
    kind character varying(10) NOT NULL,
    name character varying(150) NOT NULL,
    notes character varying(500),
    our_vendor_code character varying(50),
    pan character varying(10),
    phone character varying(20),
    pincode character varying(10),
    state character varying(80),
    CONSTRAINT business_partners_kind_check CHECK (((kind)::text = ANY ((ARRAY['CLIENT'::character varying, 'VENDOR'::character varying])::text[])))
);


--
-- Name: business_partners_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.business_partners_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: business_partners_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.business_partners_id_seq OWNED BY public.business_partners.id;


--
-- Name: candidate_verifications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.candidate_verifications (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    candidate_id bigint NOT NULL,
    document_url character varying(500),
    remarks character varying(500),
    status character varying(20) NOT NULL,
    verification_kind character varying(20) NOT NULL,
    verification_type character varying(50) NOT NULL
);


--
-- Name: candidate_verifications_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.candidate_verifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: candidate_verifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.candidate_verifications_id_seq OWNED BY public.candidate_verifications.id;


--
-- Name: candidates; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.candidates (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    applied_position character varying(150),
    converted_employee_id bigint,
    email character varying(150) NOT NULL,
    experience_years double precision,
    full_name character varying(150) NOT NULL,
    phone_number character varying(20),
    rating integer,
    resume_url character varying(500),
    source character varying(30),
    status character varying(20) NOT NULL,
    CONSTRAINT candidates_status_check CHECK (((status)::text = ANY ((ARRAY['APPLIED'::character varying, 'SCREENING'::character varying, 'SHORTLISTED'::character varying, 'INTERVIEW'::character varying, 'OFFERED'::character varying, 'HIRED'::character varying, 'REJECTED'::character varying, 'ON_HOLD'::character varying])::text[])))
);


--
-- Name: candidates_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.candidates_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: candidates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.candidates_id_seq OWNED BY public.candidates.id;


--
-- Name: claim_attachments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.claim_attachments (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    claim_id bigint NOT NULL,
    content_type character varying(50) NOT NULL,
    file_name character varying(200) NOT NULL,
    size_bytes bigint NOT NULL,
    stored_name character varying(80) NOT NULL
);


--
-- Name: claim_attachments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.claim_attachments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: claim_attachments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.claim_attachments_id_seq OWNED BY public.claim_attachments.id;


--
-- Name: client_invoices; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.client_invoices (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    amount_with_gst numeric(16,2) NOT NULL,
    amount_without_gst numeric(16,2) NOT NULL,
    bill_type character varying(30),
    client_id bigint,
    client_name character varying(150) NOT NULL,
    eway_bill_no character varying(12),
    gst_amount numeric(16,2) NOT NULL,
    invoice_date date NOT NULL,
    invoice_no character varying(100) NOT NULL,
    payment_status character varying(10) NOT NULL,
    project_name character varying(500),
    ra_bill_no character varying(50),
    work_order_no character varying(100),
    invoice_data text
);


--
-- Name: client_invoices_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.client_invoices_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: client_invoices_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.client_invoices_id_seq OWNED BY public.client_invoices.id;


--
-- Name: company_profile; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.company_profile (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    address_line1 character varying(200),
    address_line2 character varying(200),
    bank_account_name character varying(150),
    bank_account_no character varying(30),
    bank_branch character varying(100),
    bank_name character varying(100),
    company_name character varying(150) NOT NULL,
    email character varying(150),
    gstin character varying(15),
    ifsc_code character varying(11),
    micr character varying(9),
    pan character varying(10),
    phone character varying(30),
    signature_line character varying(200),
    tagline character varying(250),
    website character varying(100)
);


--
-- Name: departments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.departments (
    id bigint NOT NULL,
    org_id bigint NOT NULL,
    code character varying(20) NOT NULL,
    name character varying(150) NOT NULL,
    parent_department_id bigint,
    head_employee_id bigint,
    active boolean DEFAULT true NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    created_by character varying(255),
    updated_by character varying(255)
);


--
-- Name: departments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.departments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: departments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.departments_id_seq OWNED BY public.departments.id;


--
-- Name: designations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.designations (
    id bigint NOT NULL,
    org_id bigint NOT NULL,
    code character varying(20) NOT NULL,
    name character varying(150) NOT NULL,
    grade_level integer,
    active boolean DEFAULT true NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    created_by character varying(255),
    updated_by character varying(255)
);


--
-- Name: designations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.designations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: designations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.designations_id_seq OWNED BY public.designations.id;


--
-- Name: device_bindings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.device_bindings (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    active boolean NOT NULL,
    device_id character varying(100) NOT NULL,
    device_name character varying(150),
    employee_id bigint NOT NULL
);


--
-- Name: device_bindings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.device_bindings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: device_bindings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.device_bindings_id_seq OWNED BY public.device_bindings.id;


--
-- Name: employee_code_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.employee_code_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employee_documents; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_documents (
    id bigint NOT NULL,
    employee_id bigint NOT NULL,
    document_type character varying(50) NOT NULL,
    document_name character varying(200) NOT NULL,
    storage_url character varying(500) NOT NULL,
    expiry_date date,
    verified boolean DEFAULT false NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    created_by character varying(255),
    updated_by character varying(255)
);


--
-- Name: employee_documents_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.employee_documents_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employee_documents_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.employee_documents_id_seq OWNED BY public.employee_documents.id;


--
-- Name: employee_status_history; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_status_history (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    new_status character varying(20) NOT NULL,
    note character varying(1000) NOT NULL,
    previous_status character varying(20) NOT NULL,
    employee_id bigint NOT NULL,
    CONSTRAINT employee_status_history_new_status_check CHECK (((new_status)::text = ANY ((ARRAY['ACTIVE'::character varying, 'INACTIVE'::character varying, 'ON_LEAVE'::character varying, 'SUSPENDED'::character varying, 'RESIGNED'::character varying, 'TERMINATED'::character varying, 'RETIRED'::character varying])::text[]))),
    CONSTRAINT employee_status_history_previous_status_check CHECK (((previous_status)::text = ANY ((ARRAY['ACTIVE'::character varying, 'INACTIVE'::character varying, 'ON_LEAVE'::character varying, 'SUSPENDED'::character varying, 'RESIGNED'::character varying, 'TERMINATED'::character varying, 'RETIRED'::character varying])::text[])))
);


--
-- Name: employee_status_history_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.employee_status_history_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employee_status_history_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.employee_status_history_id_seq OWNED BY public.employee_status_history.id;


--
-- Name: employees; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employees (
    id bigint NOT NULL,
    user_id bigint,
    employee_code character varying(50) NOT NULL,
    org_id bigint NOT NULL,
    first_name character varying(100) NOT NULL,
    last_name character varying(100) NOT NULL,
    email character varying(150) NOT NULL,
    phone_number character varying(20),
    date_of_birth date,
    gender character varying(20),
    department_id bigint,
    designation_id bigint,
    reporting_manager_id bigint,
    date_of_joining date NOT NULL,
    employment_type character varying(20),
    status character varying(20) DEFAULT 'ACTIVE'::character varying NOT NULL,
    photo_url character varying(400),
    work_location character varying(150),
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    created_by character varying(255),
    updated_by character varying(255),
    category character varying(50),
    esic character varying(255),
    uan character varying(255),
    location_id bigint,
    sub_location_id bigint,
    aadhaar character varying(12),
    annual_salary numeric(14,2),
    bank_account_no character varying(30),
    bank_name character varying(100),
    daily_wage numeric(10,2),
    father_name character varying(150),
    ifsc_code character varying(15),
    fixed_take_home numeric(12,2)
);


--
-- Name: employees_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.employees_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employees_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.employees_id_seq OWNED BY public.employees.id;


--
-- Name: expense_claims; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.expense_claims (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    amount numeric(14,2) NOT NULL,
    category character varying(20) NOT NULL,
    decision_remarks character varying(500),
    description character varying(500),
    employee_id bigint NOT NULL,
    finance_user_id bigint,
    km_distance double precision,
    manager_user_id bigint,
    rate_per_km numeric(8,2),
    receipt_url character varying(500),
    status character varying(20) NOT NULL,
    travel_request_id bigint,
    claim_date date
);


--
-- Name: expense_claims_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.expense_claims_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: expense_claims_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.expense_claims_id_seq OWNED BY public.expense_claims.id;


--
-- Name: faqs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.faqs (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    active boolean NOT NULL,
    answer character varying(2000) NOT NULL,
    category character varying(50) NOT NULL,
    question character varying(300) NOT NULL
);


--
-- Name: faqs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.faqs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: faqs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.faqs_id_seq OWNED BY public.faqs.id;


--
-- Name: full_final_settlements; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.full_final_settlements (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    deductions numeric(14,2) NOT NULL,
    employee_id bigint NOT NULL,
    gratuity numeric(14,2) NOT NULL,
    last_working_day date NOT NULL,
    leave_encashment numeric(14,2) NOT NULL,
    net_payable numeric(14,2) NOT NULL,
    status character varying(20) NOT NULL
);


--
-- Name: full_final_settlements_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.full_final_settlements_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: full_final_settlements_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.full_final_settlements_id_seq OWNED BY public.full_final_settlements.id;


--
-- Name: geo_fences; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.geo_fences (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    active boolean NOT NULL,
    latitude double precision NOT NULL,
    longitude double precision NOT NULL,
    name character varying(100) NOT NULL,
    radius_meters integer NOT NULL
);


--
-- Name: geo_fences_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.geo_fences_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: geo_fences_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.geo_fences_id_seq OWNED BY public.geo_fences.id;


--
-- Name: goals; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.goals (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    description character varying(1000),
    employee_id bigint NOT NULL,
    goal_type character varying(10) NOT NULL,
    period character varying(20) NOT NULL,
    progress_pct integer NOT NULL,
    rating integer,
    status character varying(20) NOT NULL,
    target character varying(200),
    title character varying(200) NOT NULL
);


--
-- Name: goals_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.goals_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: goals_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.goals_id_seq OWNED BY public.goals.id;


--
-- Name: holidays; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.holidays (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    holiday_date date NOT NULL,
    name character varying(150) NOT NULL,
    optional boolean NOT NULL
);


--
-- Name: holidays_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.holidays_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: holidays_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.holidays_id_seq OWNED BY public.holidays.id;


--
-- Name: inventory_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.inventory_items (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    active boolean NOT NULL,
    category character varying(50),
    item_code character varying(50) NOT NULL,
    location_id bigint,
    name character varying(150) NOT NULL,
    notes character varying(500),
    quantity_on_hand numeric(14,2) NOT NULL,
    reorder_level numeric(14,2),
    unit character varying(20) NOT NULL
);


--
-- Name: inventory_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.inventory_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: inventory_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.inventory_items_id_seq OWNED BY public.inventory_items.id;


--
-- Name: inventory_transactions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.inventory_transactions (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    balance_after numeric(14,2) NOT NULL,
    employee_id bigint,
    item_id bigint NOT NULL,
    notes character varying(500),
    quantity_change numeric(14,2) NOT NULL,
    reference character varying(100),
    type character varying(20) NOT NULL
);


--
-- Name: inventory_transactions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.inventory_transactions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: inventory_transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.inventory_transactions_id_seq OWNED BY public.inventory_transactions.id;


--
-- Name: invoice_sequences; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.invoice_sequences (
    prefix character varying(100) NOT NULL,
    last_number integer NOT NULL
);


--
-- Name: leave_balances; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.leave_balances (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    employee_id bigint NOT NULL,
    entitled integer NOT NULL,
    leave_type_id bigint NOT NULL,
    leave_year integer NOT NULL,
    used integer NOT NULL
);


--
-- Name: leave_balances_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.leave_balances_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: leave_balances_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.leave_balances_id_seq OWNED BY public.leave_balances.id;


--
-- Name: leave_requests; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.leave_requests (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    approver_user_id bigint,
    decision_remarks character varying(500),
    employee_id bigint NOT NULL,
    end_date date NOT NULL,
    leave_type_id bigint NOT NULL,
    reason character varying(500),
    start_date date NOT NULL,
    status character varying(20) NOT NULL,
    total_days integer NOT NULL
);


--
-- Name: leave_requests_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.leave_requests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: leave_requests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.leave_requests_id_seq OWNED BY public.leave_requests.id;


--
-- Name: leave_types; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.leave_types (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    active boolean NOT NULL,
    code character varying(20) NOT NULL,
    max_per_year integer NOT NULL,
    name character varying(100) NOT NULL,
    paid boolean NOT NULL
);


--
-- Name: leave_types_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.leave_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: leave_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.leave_types_id_seq OWNED BY public.leave_types.id;


--
-- Name: locations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.locations (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    active boolean NOT NULL,
    name character varying(150) NOT NULL,
    org_id bigint NOT NULL
);


--
-- Name: locations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.locations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: locations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.locations_id_seq OWNED BY public.locations.id;


--
-- Name: login_history; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.login_history (
    id bigint NOT NULL,
    user_id bigint,
    login_identifier character varying(150),
    login_method character varying(20),
    status character varying(20) NOT NULL,
    failure_reason character varying(255),
    ip_address character varying(60),
    user_agent character varying(400),
    event_time timestamp without time zone NOT NULL
);


--
-- Name: login_history_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.login_history_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: login_history_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.login_history_id_seq OWNED BY public.login_history.id;


--
-- Name: offers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.offers (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    candidate_id bigint NOT NULL,
    department_id bigint,
    designation_id bigint,
    joining_date date,
    offer_letter_url character varying(500),
    offered_ctc numeric(14,2),
    status character varying(20) NOT NULL
);


--
-- Name: offers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.offers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: offers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.offers_id_seq OWNED BY public.offers.id;


--
-- Name: organizations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.organizations (
    id bigint NOT NULL,
    code character varying(20) NOT NULL,
    name character varying(150) NOT NULL,
    country character varying(100),
    city character varying(100),
    address character varying(300),
    active boolean DEFAULT true NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    created_by character varying(255),
    updated_by character varying(255)
);


--
-- Name: organizations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.organizations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: organizations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.organizations_id_seq OWNED BY public.organizations.id;


--
-- Name: payroll_runs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.payroll_runs (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    run_month integer NOT NULL,
    payslip_count integer,
    status character varying(20) NOT NULL,
    total_net numeric(16,2) NOT NULL,
    run_year integer NOT NULL
);


--
-- Name: payroll_runs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.payroll_runs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: payroll_runs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.payroll_runs_id_seq OWNED BY public.payroll_runs.id;


--
-- Name: payslips; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.payslips (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    allowances numeric(14,2) NOT NULL,
    basic numeric(14,2) NOT NULL,
    bonus numeric(14,2) NOT NULL,
    employee_id bigint NOT NULL,
    gross_earnings numeric(14,2) NOT NULL,
    hra numeric(14,2) NOT NULL,
    run_month integer NOT NULL,
    net_pay numeric(14,2) NOT NULL,
    other_deductions numeric(14,2) NOT NULL,
    overtime_pay numeric(14,2) NOT NULL,
    pf numeric(14,2) NOT NULL,
    run_id bigint NOT NULL,
    status character varying(20) NOT NULL,
    tax numeric(14,2) NOT NULL,
    total_deductions numeric(14,2) NOT NULL,
    run_year integer NOT NULL
);


--
-- Name: payslips_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.payslips_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: payslips_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.payslips_id_seq OWNED BY public.payslips.id;


--
-- Name: performance_reviews; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.performance_reviews (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    employee_id bigint NOT NULL,
    improvements character varying(1000),
    period character varying(20) NOT NULL,
    rating integer,
    reviewer_user_id bigint,
    status character varying(20) NOT NULL,
    strengths character varying(1000)
);


--
-- Name: performance_reviews_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.performance_reviews_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: performance_reviews_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.performance_reviews_id_seq OWNED BY public.performance_reviews.id;


--
-- Name: permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.permissions (
    id bigint NOT NULL,
    code character varying(100) NOT NULL,
    description character varying(255),
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    created_by character varying(255),
    updated_by character varying(255)
);


--
-- Name: permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.permissions_id_seq OWNED BY public.permissions.id;


--
-- Name: refresh_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.refresh_tokens (
    id bigint NOT NULL,
    token character varying(500) NOT NULL,
    user_id bigint NOT NULL,
    expires_at timestamp without time zone NOT NULL,
    revoked boolean DEFAULT false NOT NULL,
    created_at timestamp without time zone NOT NULL
);


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.refresh_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.refresh_tokens_id_seq OWNED BY public.refresh_tokens.id;


--
-- Name: role_permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.role_permissions (
    role_id bigint NOT NULL,
    permission_id bigint NOT NULL
);


--
-- Name: roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(255),
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    created_by character varying(255),
    updated_by character varying(255)
);


--
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.roles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- Name: salary_structures; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.salary_structures (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    active boolean NOT NULL,
    basic numeric(14,2) NOT NULL,
    effective_from date NOT NULL,
    employee_id bigint NOT NULL,
    hra numeric(14,2) NOT NULL,
    other_allowances numeric(14,2) NOT NULL
);


--
-- Name: salary_structures_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.salary_structures_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: salary_structures_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.salary_structures_id_seq OWNED BY public.salary_structures.id;


--
-- Name: shifts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shifts (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    active boolean NOT NULL,
    end_time time(6) without time zone NOT NULL,
    name character varying(50) NOT NULL,
    standard_minutes integer NOT NULL,
    start_time time(6) without time zone NOT NULL
);


--
-- Name: shifts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.shifts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: shifts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.shifts_id_seq OWNED BY public.shifts.id;


--
-- Name: sub_locations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sub_locations (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    active boolean NOT NULL,
    location_id bigint NOT NULL,
    name character varying(150) NOT NULL,
    latitude double precision,
    longitude double precision
);


--
-- Name: sub_locations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.sub_locations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sub_locations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.sub_locations_id_seq OWNED BY public.sub_locations.id;


--
-- Name: ticket_comments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ticket_comments (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    author_user_id bigint NOT NULL,
    message character varying(2000) NOT NULL,
    ticket_id bigint NOT NULL
);


--
-- Name: ticket_comments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ticket_comments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ticket_comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ticket_comments_id_seq OWNED BY public.ticket_comments.id;


--
-- Name: tickets; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tickets (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    assigned_user_id bigint,
    category character varying(10) NOT NULL,
    description character varying(2000),
    priority character varying(10) NOT NULL,
    raised_by_user_id bigint NOT NULL,
    status character varying(20) NOT NULL,
    subject character varying(200) NOT NULL,
    ticket_no character varying(30) NOT NULL
);


--
-- Name: tickets_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.tickets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tickets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.tickets_id_seq OWNED BY public.tickets.id;


--
-- Name: timesheets; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.timesheets (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    approver_user_id bigint,
    employee_id bigint NOT NULL,
    overtime_minutes integer NOT NULL,
    status character varying(20) NOT NULL,
    total_minutes integer NOT NULL,
    week_start date NOT NULL
);


--
-- Name: timesheets_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.timesheets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: timesheets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.timesheets_id_seq OWNED BY public.timesheets.id;


--
-- Name: travel_requests; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.travel_requests (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone,
    created_by character varying(255),
    updated_at timestamp(6) with time zone,
    updated_by character varying(255),
    approver_user_id bigint,
    employee_id bigint NOT NULL,
    estimated_cost numeric(14,2),
    from_date date NOT NULL,
    from_location character varying(150) NOT NULL,
    mode character varying(20),
    purpose character varying(500),
    status character varying(20) NOT NULL,
    to_date date NOT NULL,
    to_location character varying(150) NOT NULL
);


--
-- Name: travel_requests_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.travel_requests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: travel_requests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.travel_requests_id_seq OWNED BY public.travel_requests.id;


--
-- Name: user_roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_roles (
    user_id bigint NOT NULL,
    role_id bigint NOT NULL
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    employee_code character varying(50),
    email character varying(150) NOT NULL,
    phone_number character varying(20),
    password_hash character varying(255) NOT NULL,
    full_name character varying(150),
    enabled boolean DEFAULT true NOT NULL,
    account_locked boolean DEFAULT false NOT NULL,
    mfa_enabled boolean DEFAULT false NOT NULL,
    mfa_secret character varying(100),
    failed_login_attempts integer DEFAULT 0 NOT NULL,
    lock_expires_at timestamp without time zone,
    password_updated_at timestamp without time zone,
    last_login_at timestamp without time zone,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    created_by character varying(255),
    updated_by character varying(255),
    must_change_password boolean DEFAULT false NOT NULL,
    role character varying(20) DEFAULT 'EMPLOYEE'::character varying NOT NULL,
    CONSTRAINT users_role_check CHECK (((role)::text = ANY ((ARRAY['EMPLOYEE'::character varying, 'ADMIN'::character varying, 'SUPER_ADMIN'::character varying])::text[])))
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: asset_events id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asset_events ALTER COLUMN id SET DEFAULT nextval('public.asset_events_id_seq'::regclass);


--
-- Name: assets id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.assets ALTER COLUMN id SET DEFAULT nextval('public.assets_id_seq'::regclass);


--
-- Name: attendance id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance ALTER COLUMN id SET DEFAULT nextval('public.attendance_id_seq'::regclass);


--
-- Name: business_partners id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.business_partners ALTER COLUMN id SET DEFAULT nextval('public.business_partners_id_seq'::regclass);


--
-- Name: candidate_verifications id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.candidate_verifications ALTER COLUMN id SET DEFAULT nextval('public.candidate_verifications_id_seq'::regclass);


--
-- Name: candidates id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.candidates ALTER COLUMN id SET DEFAULT nextval('public.candidates_id_seq'::regclass);


--
-- Name: claim_attachments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.claim_attachments ALTER COLUMN id SET DEFAULT nextval('public.claim_attachments_id_seq'::regclass);


--
-- Name: client_invoices id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.client_invoices ALTER COLUMN id SET DEFAULT nextval('public.client_invoices_id_seq'::regclass);


--
-- Name: departments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.departments ALTER COLUMN id SET DEFAULT nextval('public.departments_id_seq'::regclass);


--
-- Name: designations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.designations ALTER COLUMN id SET DEFAULT nextval('public.designations_id_seq'::regclass);


--
-- Name: device_bindings id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.device_bindings ALTER COLUMN id SET DEFAULT nextval('public.device_bindings_id_seq'::regclass);


--
-- Name: employee_documents id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_documents ALTER COLUMN id SET DEFAULT nextval('public.employee_documents_id_seq'::regclass);


--
-- Name: employee_status_history id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_status_history ALTER COLUMN id SET DEFAULT nextval('public.employee_status_history_id_seq'::regclass);


--
-- Name: employees id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees ALTER COLUMN id SET DEFAULT nextval('public.employees_id_seq'::regclass);


--
-- Name: expense_claims id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.expense_claims ALTER COLUMN id SET DEFAULT nextval('public.expense_claims_id_seq'::regclass);


--
-- Name: faqs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.faqs ALTER COLUMN id SET DEFAULT nextval('public.faqs_id_seq'::regclass);


--
-- Name: full_final_settlements id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.full_final_settlements ALTER COLUMN id SET DEFAULT nextval('public.full_final_settlements_id_seq'::regclass);


--
-- Name: geo_fences id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.geo_fences ALTER COLUMN id SET DEFAULT nextval('public.geo_fences_id_seq'::regclass);


--
-- Name: goals id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.goals ALTER COLUMN id SET DEFAULT nextval('public.goals_id_seq'::regclass);


--
-- Name: holidays id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.holidays ALTER COLUMN id SET DEFAULT nextval('public.holidays_id_seq'::regclass);


--
-- Name: inventory_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_items ALTER COLUMN id SET DEFAULT nextval('public.inventory_items_id_seq'::regclass);


--
-- Name: inventory_transactions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_transactions ALTER COLUMN id SET DEFAULT nextval('public.inventory_transactions_id_seq'::regclass);


--
-- Name: leave_balances id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_balances ALTER COLUMN id SET DEFAULT nextval('public.leave_balances_id_seq'::regclass);


--
-- Name: leave_requests id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_requests ALTER COLUMN id SET DEFAULT nextval('public.leave_requests_id_seq'::regclass);


--
-- Name: leave_types id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_types ALTER COLUMN id SET DEFAULT nextval('public.leave_types_id_seq'::regclass);


--
-- Name: locations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.locations ALTER COLUMN id SET DEFAULT nextval('public.locations_id_seq'::regclass);


--
-- Name: login_history id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.login_history ALTER COLUMN id SET DEFAULT nextval('public.login_history_id_seq'::regclass);


--
-- Name: offers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.offers ALTER COLUMN id SET DEFAULT nextval('public.offers_id_seq'::regclass);


--
-- Name: organizations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.organizations ALTER COLUMN id SET DEFAULT nextval('public.organizations_id_seq'::regclass);


--
-- Name: payroll_runs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payroll_runs ALTER COLUMN id SET DEFAULT nextval('public.payroll_runs_id_seq'::regclass);


--
-- Name: payslips id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payslips ALTER COLUMN id SET DEFAULT nextval('public.payslips_id_seq'::regclass);


--
-- Name: performance_reviews id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.performance_reviews ALTER COLUMN id SET DEFAULT nextval('public.performance_reviews_id_seq'::regclass);


--
-- Name: permissions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions ALTER COLUMN id SET DEFAULT nextval('public.permissions_id_seq'::regclass);


--
-- Name: refresh_tokens id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.refresh_tokens ALTER COLUMN id SET DEFAULT nextval('public.refresh_tokens_id_seq'::regclass);


--
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- Name: salary_structures id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.salary_structures ALTER COLUMN id SET DEFAULT nextval('public.salary_structures_id_seq'::regclass);


--
-- Name: shifts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shifts ALTER COLUMN id SET DEFAULT nextval('public.shifts_id_seq'::regclass);


--
-- Name: sub_locations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sub_locations ALTER COLUMN id SET DEFAULT nextval('public.sub_locations_id_seq'::regclass);


--
-- Name: ticket_comments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ticket_comments ALTER COLUMN id SET DEFAULT nextval('public.ticket_comments_id_seq'::regclass);


--
-- Name: tickets id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tickets ALTER COLUMN id SET DEFAULT nextval('public.tickets_id_seq'::regclass);


--
-- Name: timesheets id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.timesheets ALTER COLUMN id SET DEFAULT nextval('public.timesheets_id_seq'::regclass);


--
-- Name: travel_requests id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_requests ALTER COLUMN id SET DEFAULT nextval('public.travel_requests_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: asset_events; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.asset_events (id, created_at, created_by, updated_at, updated_by, asset_id, item_condition, employee_id, event_date, expected_return_on, notes, type) FROM stdin;
5	2026-11-25 16:33:15.641156+00	admin@hrms.local	2026-11-25 16:33:15.641156+00	admin@hrms.local	3	\N	\N	2026-11-25	\N	Added to the asset register	CREATED
6	2026-11-25 16:33:15.669691+00	admin@hrms.local	2026-11-25 16:33:15.669691+00	admin@hrms.local	4	\N	\N	2026-11-25	\N	Added to the asset register	CREATED
7	2026-11-25 16:33:15.699216+00	admin@hrms.local	2026-11-25 16:33:15.699216+00	admin@hrms.local	5	\N	\N	2026-11-25	\N	Added to the asset register	CREATED
8	2026-11-25 16:33:15.725275+00	admin@hrms.local	2026-11-25 16:33:15.725275+00	admin@hrms.local	6	\N	\N	2026-11-25	\N	Added to the asset register	CREATED
9	2026-11-25 16:33:15.752288+00	admin@hrms.local	2026-11-25 16:33:15.752288+00	admin@hrms.local	7	\N	\N	2026-11-25	\N	Added to the asset register	CREATED
10	2026-11-25 16:33:15.775815+00	admin@hrms.local	2026-11-25 16:33:15.775815+00	admin@hrms.local	8	\N	\N	2026-11-25	\N	Added to the asset register	CREATED
11	2026-11-25 16:33:15.795326+00	admin@hrms.local	2026-11-25 16:33:15.795326+00	admin@hrms.local	9	\N	\N	2026-11-25	\N	Added to the asset register	CREATED
12	2026-11-25 16:33:15.814336+00	admin@hrms.local	2026-11-25 16:33:15.814336+00	admin@hrms.local	10	\N	\N	2026-11-25	\N	Added to the asset register	CREATED
13	2026-11-25 16:33:15.858911+00	admin@hrms.local	2026-11-25 16:33:15.858911+00	admin@hrms.local	11	\N	\N	2026-11-25	\N	Added to the asset register	CREATED
14	2026-11-25 16:33:15.880428+00	admin@hrms.local	2026-11-25 16:33:15.880428+00	admin@hrms.local	12	\N	\N	2026-11-25	\N	Added to the asset register	CREATED
15	2026-11-25 16:33:15.901445+00	admin@hrms.local	2026-11-25 16:33:15.901445+00	admin@hrms.local	13	\N	\N	2026-11-25	\N	Added to the asset register	CREATED
16	2026-11-25 16:33:15.922963+00	admin@hrms.local	2026-11-25 16:33:15.922963+00	admin@hrms.local	14	\N	\N	2026-11-25	\N	Added to the asset register	CREATED
17	2026-11-25 16:33:15.941488+00	admin@hrms.local	2026-11-25 16:33:15.941488+00	admin@hrms.local	15	\N	\N	2026-11-25	\N	Added to the asset register	CREATED
18	2026-11-25 16:33:15.961017+00	admin@hrms.local	2026-11-25 16:33:15.961017+00	admin@hrms.local	16	\N	\N	2026-11-25	\N	Added to the asset register	CREATED
19	2026-11-25 16:33:16.015051+00	admin@hrms.local	2026-11-25 16:33:16.015051+00	admin@hrms.local	3	NEW	1	2026-11-25	\N	Office laptop for HR work	ASSIGNED
20	2026-11-25 16:33:16.042817+00	admin@hrms.local	2026-11-25 16:33:16.042817+00	admin@hrms.local	5	GOOD	5	2026-11-25	2026-12-05	Site supervisor mobile	ASSIGNED
21	2026-11-25 16:33:16.064822+00	admin@hrms.local	2026-11-25 16:33:16.064822+00	admin@hrms.local	8	GOOD	5	2026-11-25	2026-12-05	For the Sambalpur cluster job	ASSIGNED
22	2026-11-25 16:33:16.088356+00	admin@hrms.local	2026-11-25 16:33:16.088356+00	admin@hrms.local	9	GOOD	7	2026-11-25	\N	Cable tray cutting	ASSIGNED
23	2026-11-25 16:33:16.109886+00	admin@hrms.local	2026-11-25 16:33:16.109886+00	admin@hrms.local	11	GOOD	8	2026-11-25	2026-12-05	Insulation testing at site	ASSIGNED
24	2026-11-25 16:33:16.13693+00	admin@hrms.local	2026-11-25 16:33:16.13693+00	admin@hrms.local	10	GOOD	7	2026-11-25	\N	\N	ASSIGNED
25	2026-11-25 16:33:16.167464+00	admin@hrms.local	2026-11-25 16:33:16.167464+00	admin@hrms.local	10	GOOD	7	2026-11-25	\N	Job finished	RETURNED
26	2026-11-25 16:33:16.189469+00	admin@hrms.local	2026-11-25 16:33:16.189469+00	admin@hrms.local	10	GOOD	8	2026-11-25	\N	Panel commissioning	ASSIGNED
27	2026-11-25 16:33:16.213001+00	admin@hrms.local	2026-11-25 16:33:16.213001+00	admin@hrms.local	10	FAIR	8	2026-11-25	\N	Leads worn	RETURNED
28	2026-11-25 16:33:16.236514+00	admin@hrms.local	2026-11-25 16:33:16.236514+00	admin@hrms.local	7	FAIR	7	2026-11-25	\N	Borewell pump job	ASSIGNED
29	2026-11-25 16:33:16.262036+00	admin@hrms.local	2026-11-25 16:33:16.262036+00	admin@hrms.local	7	DAMAGED	7	2026-11-25	\N	Winding burnt, sent to rewinding	RETURNED
30	2026-11-25 16:33:16.263036+00	admin@hrms.local	2026-11-25 16:33:16.263036+00	admin@hrms.local	7	DAMAGED	\N	2026-11-25	\N	Returned damaged	SENT_TO_REPAIR
31	2026-11-25 16:33:16.292569+00	admin@hrms.local	2026-11-25 16:33:16.292569+00	admin@hrms.local	16	FAIR	\N	2026-11-25	\N	Out of warranty, scrapped	RETIRED
32	2026-11-25 16:33:16.313598+00	admin@hrms.local	2026-11-25 16:33:16.313598+00	admin@hrms.local	15	GOOD	\N	2026-11-25	\N	Annual service at the dealer	SENT_TO_REPAIR
33	2026-11-25 16:38:08.463668+00	admin@hrms.local	2026-11-25 16:38:08.463668+00	admin@hrms.local	14	NEW	\N	2026-11-25	\N	\N	SENT_TO_REPAIR
\.


--
-- Data for Name: assets; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.assets (id, created_at, created_by, updated_at, updated_by, asset_tag, asset_type, assigned_employee_id, assigned_on, name, status, brand, item_condition, expected_return_on, location_id, model, notes, purchase_cost, purchase_date, serial_number, warranty_until) FROM stdin;
4	2026-11-25 16:33:15.665701+00	admin@hrms.local	2026-11-25 16:33:15.672688+00	admin@hrms.local	AST-00004	Laptop	\N	\N	HP ProBook 440 G10 Laptop	AVAILABLE	HP	GOOD	\N	1	ProBook 440 G10	\N	54900.00	2025-09-03	HP440-5TR72Q	2028-09-02
6	2026-11-25 16:33:15.721226+00	admin@hrms.local	2026-11-25 16:33:15.728272+00	admin@hrms.local	AST-00006	Tool	\N	\N	3-Phase Induction Motor 5 HP	AVAILABLE	Crompton	GOOD	\N	3	Greaves 5HP 1440RPM	\N	21500.00	2025-03-15	CG5HP-77120	2027-03-14
12	2026-11-25 16:33:15.876917+00	admin@hrms.local	2026-11-25 16:33:15.88144+00	admin@hrms.local	AST-00012	Measuring Instrument	\N	\N	Clamp Meter	AVAILABLE	Meco	GOOD	\N	2	2700	\N	4200.00	2025-04-22	MC2700-61529	2026-04-21
13	2026-11-25 16:33:15.898447+00	admin@hrms.local	2026-11-25 16:33:15.902449+00	admin@hrms.local	AST-00013	Tool	\N	\N	Aluminium Extension Ladder 12 ft	AVAILABLE	Eurostar	FAIR	\N	1	EL-12	\N	6800.00	2024-08-05	EL12-90417	\N
3	2026-11-25 16:33:15.636165+00	admin@hrms.local	2026-11-25 16:33:16.023051+00	admin@hrms.local	AST-00003	Laptop	1	2026-11-25	Dell Latitude 3440 Laptop	ASSIGNED	Dell	NEW	\N	1	Latitude 3440	\N	58500.00	2025-06-12	DL3440-8K2X91	2028-06-11
8	2026-11-25 16:33:15.772813+00	admin@hrms.local	2026-11-25 16:33:16.070346+00	admin@hrms.local	AST-00008	Tool	5	2026-11-25	Hammer Drill Machine	ASSIGNED	Bosch	GOOD	2026-12-05	1	GBH 2-26 DRE	\N	9200.00	2025-07-01	BGH226-440192	2027-06-30
9	2026-11-25 16:33:15.792326+00	admin@hrms.local	2026-11-25 16:33:16.093352+00	admin@hrms.local	AST-00009	Tool	7	2026-11-25	Angle Grinder 4 inch	ASSIGNED	Makita	GOOD	\N	1	GA4030	\N	3400.00	2025-07-01	MK4030-88213	2026-06-30
11	2026-11-25 16:33:15.854912+00	admin@hrms.local	2026-11-25 16:33:16.114888+00	admin@hrms.local	AST-00011	Measuring Instrument	8	2026-11-25	Insulation Resistance Tester (Megger)	ASSIGNED	Kyoritsu	GOOD	2026-12-05	1	KEW 3125A	\N	42000.00	2025-02-10	KY3125-550871	2027-02-09
10	2026-11-25 16:33:15.811343+00	admin@hrms.local	2026-11-25 16:33:16.216995+00	admin@hrms.local	AST-00010	Measuring Instrument	\N	\N	Digital Multimeter	AVAILABLE	Fluke	FAIR	\N	1	117	\N	17500.00	2025-02-10	FLK117-19283746	2028-02-09
7	2026-11-25 16:33:15.748281+00	admin@hrms.local	2026-11-25 16:33:16.26604+00	admin@hrms.local	AST-00007	Tool	\N	\N	Submersible Pump Motor 2 HP	IN_REPAIR	Kirloskar	DAMAGED	\N	3	KOS-2HP	\N	16800.00	2024-11-08	KS2HP-30981	2026-11-07
16	2026-11-25 16:33:15.958003+00	admin@hrms.local	2026-11-25 16:33:16.295567+00	admin@hrms.local	AST-00016	Laptop	\N	\N	Dell OptiPlex Desktop (old)	RETIRED	Dell	FAIR	\N	1	OptiPlex 3050	\N	34000.00	2019-04-01	DO3050-1B77	2022-03-31
15	2026-11-25 16:33:15.938487+00	admin@hrms.local	2026-11-25 16:33:16.316598+00	admin@hrms.local	AST-00015	Tool	\N	\N	Portable Generator 5 kVA	IN_REPAIR	Honda	GOOD	\N	3	EP 5000	\N	96000.00	2024-02-14	HEP5000-70332	2027-02-13
5	2026-11-25 16:33:15.693205+00	admin@hrms.local	2026-11-25 16:33:28.706076+00	admin@hrms.local	AST-00005	Mobile	5	2026-11-25	Samsung Galaxy A15 Mobile	ASSIGNED	Samsung	GOOD	2026-12-05	1	Galaxy A15	\N	14999.00	2025-10-20	RZ8T4412KLM	2026-12-15
14	2026-11-25 16:33:15.918967+00	admin@hrms.local	2026-11-25 16:38:08.466667+00	admin@hrms.local	AST-00014	Safety Equipment	\N	\N	Full Body Safety Harness	IN_REPAIR	Karam	NEW	\N	1	PN 41	\N	2900.00	2025-05-18	KR-PN41-2231	2027-05-17
\.


--
-- Data for Name: attendance; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attendance (id, created_at, created_by, updated_at, updated_by, attendance_date, biometric_verified, device_id, employee_id, face_verified, issues_faced, overtime_minutes, punch_in_at, punch_in_lat, punch_in_lng, punch_out_at, punch_out_lat, punch_out_lng, selfie_in_url, selfie_out_url, shift_id, source, status, tasks_completed, within_geofence, work_report_submitted, work_summary, worked_minutes) FROM stdin;
1	2026-09-26 11:26:19.291323+00	admin@hrms.local	2026-09-26 11:29:31.032986+00	admin@hrms.local	2026-09-26	f	\N	1	f	\N	0	2026-09-26 11:26:19.287312+00	12.97	77.59	2026-09-26 11:29:31.031985+00	12.97	77.59	\N	\N	\N	WEB	HALF_DAY	Fixed bug X	t	t	Worked on module Y	3
2	2026-11-24 16:32:06.295144+00	admin@hrms.local	2026-11-24 16:38:25.663374+00	admin@hrms.local	2026-11-24	f	32461563-af3f-4b8e-84e6-4b42c9e84f41	1	t	test	0	2026-11-24 16:32:06.290132+00	18.5344	73.883	2026-11-24 16:38:25.661371+00	18.5344	73.883	selfie://captured/1795537926223	selfie://captured/1795538305610	\N	WEB	HALF_DAY	completed	t	t	test	6
3	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-25	f	\N	6	t	\N	19	2026-11-25 03:23:00+00	\N	\N	2026-11-25 11:42:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	499
4	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-24	f	\N	6	t	\N	66	2026-11-24 03:25:00+00	\N	\N	2026-11-24 12:31:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	546
5	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-23	f	\N	6	t	\N	58	2026-11-23 03:30:00+00	\N	\N	2026-11-23 12:28:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	538
6	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-21	f	\N	6	t	\N	0	2026-11-21 03:36:00+00	\N	\N	2026-11-21 07:23:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Cable laying and termination	t	t	Routine daily work completed	227
7	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-20	f	\N	6	t	\N	19	2026-11-20 03:16:00+00	\N	\N	2026-11-20 11:35:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	499
8	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-19	f	\N	6	t	\N	16	2026-11-19 03:30:00+00	\N	\N	2026-11-19 11:46:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	496
9	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-18	f	\N	6	f	\N	47	2026-11-18 03:54:00+00	\N	\N	2026-11-18 12:41:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	527
10	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-17	f	\N	6	t	\N	47	2026-11-17 03:45:00+00	\N	\N	2026-11-17 12:32:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	527
11	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-16	f	\N	6	t	\N	67	2026-11-16 03:49:00+00	\N	\N	2026-11-16 12:56:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	547
12	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-14	f	\N	6	t	\N	12	2026-11-14 03:25:00+00	\N	\N	2026-11-14 11:37:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	492
13	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-13	f	\N	6	t	\N	25	2026-11-13 03:43:00+00	\N	\N	2026-11-13 12:08:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	505
14	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-11	f	\N	6	t	\N	93	2026-11-11 03:31:00+00	\N	\N	2026-11-11 13:04:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	573
15	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-10	f	\N	6	t	\N	99	2026-11-10 03:26:00+00	\N	\N	2026-11-10 13:05:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	579
16	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-09	f	\N	6	t	\N	50	2026-11-09 03:17:00+00	\N	\N	2026-11-09 12:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	530
17	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-07	f	\N	6	t	\N	0	2026-11-07 03:40:00+00	\N	\N	2026-11-07 06:43:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Site wiring and panel checks	t	t	Routine daily work completed	183
18	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-06	f	\N	6	t	\N	90	2026-11-06 03:36:00+00	\N	\N	2026-11-06 13:06:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	570
19	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-05	f	\N	6	t	\N	28	2026-11-05 03:39:00+00	\N	\N	2026-11-05 12:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	508
20	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-04	f	\N	6	t	\N	10	2026-11-04 03:20:00+00	\N	\N	2026-11-04 11:30:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	490
21	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-03	f	\N	6	t	\N	0	2026-11-03 03:26:00+00	\N	\N	2026-11-03 11:17:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	471
22	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-02	f	\N	6	t	\N	55	2026-11-02 03:15:00+00	\N	\N	2026-11-02 12:10:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	535
23	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-31	f	\N	6	t	\N	43	2026-10-31 03:37:00+00	\N	\N	2026-10-31 12:20:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	523
24	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-30	f	\N	6	t	\N	18	2026-10-30 03:18:00+00	\N	\N	2026-10-30 11:36:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	498
25	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-29	f	\N	6	t	\N	0	2026-10-29 03:46:00+00	\N	\N	2026-10-29 07:27:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Cable laying and termination	t	t	Routine daily work completed	221
26	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-27	f	\N	6	t	\N	81	2026-10-27 03:24:00+00	\N	\N	2026-10-27 12:45:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	561
27	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-26	f	\N	6	t	\N	88	2026-10-26 03:34:00+00	\N	\N	2026-10-26 13:02:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	568
28	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-24	f	\N	6	t	\N	0	2026-10-24 03:42:00+00	\N	\N	2026-10-24 06:54:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Site wiring and panel checks	t	t	Routine daily work completed	192
29	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-23	f	\N	6	t	\N	18	2026-10-23 03:31:00+00	\N	\N	2026-10-23 11:49:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	498
30	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-22	f	\N	6	t	\N	85	2026-10-22 03:48:00+00	\N	\N	2026-10-22 13:13:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	565
31	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-21	f	\N	6	t	\N	0	2026-10-21 03:34:00+00	\N	\N	2026-10-21 07:13:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Cable laying and termination	t	t	Routine daily work completed	219
32	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-20	f	\N	6	f	\N	74	2026-10-20 03:54:00+00	\N	\N	2026-10-20 13:08:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	554
33	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-19	f	\N	6	t	\N	73	2026-10-19 03:34:00+00	\N	\N	2026-10-19 12:47:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	553
34	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-17	f	\N	6	t	\N	31	2026-10-17 03:40:00+00	\N	\N	2026-10-17 12:11:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	511
35	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-16	f	\N	6	t	\N	0	2026-10-16 03:27:00+00	\N	\N	2026-10-16 06:43:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Site wiring and panel checks	t	t	Routine daily work completed	196
36	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-15	f	\N	6	t	\N	37	2026-10-15 03:24:00+00	\N	\N	2026-10-15 12:01:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	517
37	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-14	f	\N	6	t	\N	31	2026-10-14 03:48:00+00	\N	\N	2026-10-14 12:19:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	511
38	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-13	f	\N	6	t	\N	81	2026-10-13 03:33:00+00	\N	\N	2026-10-13 12:54:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	561
39	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-12	f	\N	6	t	\N	1	2026-10-12 03:39:00+00	\N	\N	2026-10-12 11:40:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	481
40	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-10	f	\N	6	t	\N	60	2026-10-10 03:46:00+00	\N	\N	2026-10-10 12:46:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	540
41	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-08	f	\N	6	t	\N	98	2026-10-08 03:42:00+00	\N	\N	2026-10-08 13:20:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	578
42	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-07	f	\N	6	f	\N	38	2026-10-07 03:54:00+00	\N	\N	2026-10-07 12:32:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	518
43	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-06	f	\N	6	t	\N	50	2026-10-06 03:21:00+00	\N	\N	2026-10-06 12:11:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	530
44	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-05	f	\N	6	t	\N	44	2026-10-05 03:15:00+00	\N	\N	2026-10-05 11:59:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	524
45	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-03	f	\N	6	t	\N	0	2026-10-03 03:29:00+00	\N	\N	2026-10-03 07:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Cable laying and termination	t	t	Routine daily work completed	218
46	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-01	f	\N	6	t	\N	25	2026-10-01 03:17:00+00	\N	\N	2026-10-01 11:42:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	505
47	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-30	f	\N	6	t	\N	16	2026-09-30 03:34:00+00	\N	\N	2026-09-30 11:50:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	496
48	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-29	f	\N	6	t	\N	34	2026-09-29 03:45:00+00	\N	\N	2026-09-29 12:19:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	514
49	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-26	f	\N	6	t	\N	35	2026-09-26 03:24:00+00	\N	\N	2026-09-26 11:59:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	515
50	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-25	f	\N	6	t	\N	10	2026-09-25 03:24:00+00	\N	\N	2026-09-25 11:34:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	490
51	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-24	f	\N	6	t	\N	33	2026-09-24 03:16:00+00	\N	\N	2026-09-24 11:49:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	513
52	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-23	f	\N	6	t	\N	50	2026-09-23 03:34:00+00	\N	\N	2026-09-23 12:24:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	530
53	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-21	f	\N	6	t	\N	71	2026-09-21 03:48:00+00	\N	\N	2026-09-21 12:59:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	551
54	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-19	f	\N	6	t	\N	1	2026-09-19 03:33:00+00	\N	\N	2026-09-19 11:34:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	481
55	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-18	f	\N	6	t	\N	79	2026-09-18 03:35:00+00	\N	\N	2026-09-18 12:54:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	559
56	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-17	f	\N	6	t	\N	34	2026-09-17 03:43:00+00	\N	\N	2026-09-17 12:17:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	514
57	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-16	f	\N	6	t	\N	76	2026-09-16 03:49:00+00	\N	\N	2026-09-16 13:05:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	556
58	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-15	f	\N	6	t	\N	95	2026-09-15 03:33:00+00	\N	\N	2026-09-15 13:08:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	575
59	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-14	f	\N	6	f	\N	54	2026-09-14 03:54:00+00	\N	\N	2026-09-14 12:48:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	534
60	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-12	f	\N	6	t	\N	81	2026-09-12 03:46:00+00	\N	\N	2026-09-12 13:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	561
61	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-11	f	\N	6	t	\N	58	2026-09-11 03:42:00+00	\N	\N	2026-09-11 12:40:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	538
62	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-10	f	\N	6	t	\N	5	2026-09-10 03:36:00+00	\N	\N	2026-09-10 11:41:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	485
63	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-09	f	\N	6	t	\N	61	2026-09-09 03:30:00+00	\N	\N	2026-09-09 12:31:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	541
64	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-08	f	\N	6	t	\N	74	2026-09-08 03:34:00+00	\N	\N	2026-09-08 12:48:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	554
65	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-05	f	\N	6	t	\N	87	2026-09-05 03:37:00+00	\N	\N	2026-09-05 13:04:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	567
66	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-04	f	\N	6	t	\N	36	2026-09-04 03:31:00+00	\N	\N	2026-09-04 12:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	516
67	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-03	f	\N	6	t	\N	34	2026-09-03 03:23:00+00	\N	\N	2026-09-03 11:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	514
68	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-02	f	\N	6	t	\N	30	2026-09-02 03:44:00+00	\N	\N	2026-09-02 12:14:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	510
69	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-01	f	\N	6	t	\N	21	2026-09-01 03:43:00+00	\N	\N	2026-09-01 12:04:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	501
70	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-31	f	\N	6	t	\N	16	2026-08-31 03:24:00+00	\N	\N	2026-08-31 11:40:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	496
71	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-29	f	\N	6	t	\N	58	2026-08-29 03:40:00+00	\N	\N	2026-08-29 12:38:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	538
72	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-28	f	\N	6	f	\N	19	2026-08-28 03:51:00+00	\N	\N	2026-08-28 12:10:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	499
73	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-26	f	\N	6	f	\N	66	2026-08-26 03:54:00+00	\N	\N	2026-08-26 13:00:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	546
74	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-25	f	\N	5	t	\N	58	2026-11-25 03:31:00+00	\N	\N	2026-11-25 12:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	538
75	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-23	f	\N	5	t	\N	72	2026-11-23 03:44:00+00	\N	\N	2026-11-23 12:56:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	552
76	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-21	f	\N	5	t	\N	54	2026-11-21 03:33:00+00	\N	\N	2026-11-21 12:27:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	534
77	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-20	f	\N	5	t	\N	87	2026-11-20 03:20:00+00	\N	\N	2026-11-20 12:47:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	567
78	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-19	f	\N	5	t	\N	64	2026-11-19 03:38:00+00	\N	\N	2026-11-19 12:42:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	544
79	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-18	f	\N	5	t	\N	7	2026-11-18 03:31:00+00	\N	\N	2026-11-18 11:38:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	487
80	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-17	f	\N	5	t	\N	77	2026-11-17 03:46:00+00	\N	\N	2026-11-17 13:03:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	557
81	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-16	f	\N	5	t	\N	39	2026-11-16 03:37:00+00	\N	\N	2026-11-16 12:16:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	519
82	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-14	f	\N	5	t	\N	87	2026-11-14 03:49:00+00	\N	\N	2026-11-14 13:16:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	567
83	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-13	f	\N	5	t	\N	3	2026-11-13 03:19:00+00	\N	\N	2026-11-13 11:22:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	483
84	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-12	f	\N	5	t	\N	25	2026-11-12 03:38:00+00	\N	\N	2026-11-12 12:03:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	505
85	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-11	f	\N	5	t	\N	32	2026-11-11 03:38:00+00	\N	\N	2026-11-11 12:10:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	512
86	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-10	f	\N	5	t	\N	22	2026-11-10 03:18:00+00	\N	\N	2026-11-10 11:40:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	502
87	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-09	f	\N	5	t	\N	55	2026-11-09 03:48:00+00	\N	\N	2026-11-09 12:43:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	535
88	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-07	f	\N	5	t	\N	93	2026-11-07 03:25:00+00	\N	\N	2026-11-07 12:58:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	573
89	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-06	f	\N	5	t	\N	30	2026-11-06 03:38:00+00	\N	\N	2026-11-06 12:08:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	510
90	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-05	f	\N	5	t	\N	80	2026-11-05 03:42:00+00	\N	\N	2026-11-05 13:02:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	560
91	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-04	f	\N	5	t	\N	55	2026-11-04 03:38:00+00	\N	\N	2026-11-04 12:33:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	535
92	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-03	f	\N	5	t	\N	25	2026-11-03 03:30:00+00	\N	\N	2026-11-03 11:55:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	505
93	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-02	f	\N	5	f	\N	98	2026-11-02 03:54:00+00	\N	\N	2026-11-02 13:32:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	578
94	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-31	f	\N	5	f	\N	70	2026-10-31 03:52:00+00	\N	\N	2026-10-31 13:02:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	550
95	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-29	f	\N	5	t	\N	31	2026-10-29 03:24:00+00	\N	\N	2026-10-29 11:55:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	511
96	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-28	f	\N	5	t	\N	51	2026-10-28 03:26:00+00	\N	\N	2026-10-28 12:17:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	531
97	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-27	f	\N	5	t	\N	64	2026-10-27 03:30:00+00	\N	\N	2026-10-27 12:34:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	544
98	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-24	f	\N	5	t	\N	62	2026-10-24 03:42:00+00	\N	\N	2026-10-24 12:44:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	542
99	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-23	f	\N	5	t	\N	41	2026-10-23 03:18:00+00	\N	\N	2026-10-23 11:59:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	521
100	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-22	f	\N	5	t	\N	42	2026-10-22 03:40:00+00	\N	\N	2026-10-22 12:22:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	522
101	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-21	f	\N	5	f	\N	43	2026-10-21 03:53:00+00	\N	\N	2026-10-21 12:36:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	523
102	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-20	f	\N	5	t	\N	51	2026-10-20 03:38:00+00	\N	\N	2026-10-20 12:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	531
103	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-19	f	\N	5	t	\N	21	2026-10-19 03:43:00+00	\N	\N	2026-10-19 12:04:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	501
104	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-17	f	\N	5	f	\N	66	2026-10-17 03:51:00+00	\N	\N	2026-10-17 12:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	546
105	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-16	f	\N	5	t	\N	74	2026-10-16 03:15:00+00	\N	\N	2026-10-16 12:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	554
106	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-15	f	\N	5	t	\N	59	2026-10-15 03:36:00+00	\N	\N	2026-10-15 12:35:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	539
107	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-14	f	\N	5	t	\N	34	2026-10-14 03:43:00+00	\N	\N	2026-10-14 12:17:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	514
108	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-12	f	\N	5	f	\N	75	2026-10-12 03:52:00+00	\N	\N	2026-10-12 13:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	555
109	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-10	f	\N	5	t	\N	49	2026-10-10 03:22:00+00	\N	\N	2026-10-10 12:11:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	529
110	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-09	f	\N	5	t	\N	37	2026-10-09 03:25:00+00	\N	\N	2026-10-09 12:02:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	517
111	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-08	f	\N	5	f	\N	83	2026-10-08 03:52:00+00	\N	\N	2026-10-08 13:15:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	563
112	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-07	f	\N	5	f	\N	90	2026-10-07 03:52:00+00	\N	\N	2026-10-07 13:22:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	570
113	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-06	f	\N	5	t	\N	56	2026-10-06 03:17:00+00	\N	\N	2026-10-06 12:13:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	536
114	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-05	f	\N	5	t	\N	32	2026-10-05 03:27:00+00	\N	\N	2026-10-05 11:59:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	512
115	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-03	f	\N	5	t	\N	0	2026-10-03 03:44:00+00	\N	\N	2026-10-03 07:06:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Motor maintenance and testing	t	t	Routine daily work completed	202
116	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-01	f	\N	5	t	\N	8	2026-10-01 03:28:00+00	\N	\N	2026-10-01 11:36:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	488
117	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-30	f	\N	5	t	\N	74	2026-09-30 03:15:00+00	\N	\N	2026-09-30 12:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	554
118	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-29	f	\N	5	t	\N	39	2026-09-29 03:43:00+00	\N	\N	2026-09-29 12:22:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	519
119	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-28	f	\N	5	t	\N	0	2026-09-28 03:50:00+00	\N	\N	2026-09-28 11:47:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	477
120	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-25	f	\N	5	t	\N	77	2026-09-25 03:15:00+00	\N	\N	2026-09-25 12:32:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	557
121	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-24	f	\N	5	t	\N	53	2026-09-24 03:27:00+00	\N	\N	2026-09-24 12:20:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	533
122	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-23	f	\N	5	t	\N	84	2026-09-23 03:27:00+00	\N	\N	2026-09-23 12:51:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	564
123	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-22	f	\N	5	t	\N	96	2026-09-22 03:43:00+00	\N	\N	2026-09-22 13:19:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	576
124	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-21	f	\N	5	t	\N	14	2026-09-21 03:15:00+00	\N	\N	2026-09-21 11:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	494
125	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-19	f	\N	5	t	\N	41	2026-09-19 03:29:00+00	\N	\N	2026-09-19 12:10:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	521
126	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-18	f	\N	5	t	\N	8	2026-09-18 03:33:00+00	\N	\N	2026-09-18 11:41:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	488
127	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-17	f	\N	5	t	\N	75	2026-09-17 03:34:00+00	\N	\N	2026-09-17 12:49:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	555
128	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-16	f	\N	5	t	\N	10	2026-09-16 03:34:00+00	\N	\N	2026-09-16 11:44:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	490
129	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-15	f	\N	5	t	\N	57	2026-09-15 03:16:00+00	\N	\N	2026-09-15 12:13:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	537
130	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-14	f	\N	5	f	\N	2	2026-09-14 03:54:00+00	\N	\N	2026-09-14 11:56:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	482
131	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-12	f	\N	5	t	\N	18	2026-09-12 03:18:00+00	\N	\N	2026-09-12 11:36:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	498
132	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-11	f	\N	5	t	\N	0	2026-09-11 03:31:00+00	\N	\N	2026-09-11 11:27:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	476
133	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-09	f	\N	5	t	\N	12	2026-09-09 03:34:00+00	\N	\N	2026-09-09 11:46:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	492
134	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-08	f	\N	5	t	\N	37	2026-09-08 03:20:00+00	\N	\N	2026-09-08 11:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	517
135	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-07	f	\N	5	t	\N	55	2026-09-07 03:44:00+00	\N	\N	2026-09-07 12:39:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	535
136	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-05	f	\N	5	t	\N	46	2026-09-05 03:41:00+00	\N	\N	2026-09-05 12:27:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	526
137	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-03	f	\N	5	f	\N	69	2026-09-03 03:51:00+00	\N	\N	2026-09-03 13:00:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	549
138	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-02	f	\N	5	t	\N	11	2026-09-02 03:23:00+00	\N	\N	2026-09-02 11:34:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	491
139	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-01	f	\N	5	t	\N	42	2026-09-01 03:16:00+00	\N	\N	2026-09-01 11:58:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	522
140	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-31	f	\N	5	t	\N	17	2026-08-31 03:16:00+00	\N	\N	2026-08-31 11:33:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	497
141	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-29	f	\N	5	t	\N	48	2026-08-29 03:19:00+00	\N	\N	2026-08-29 12:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	528
142	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-28	f	\N	5	t	\N	47	2026-08-28 03:48:00+00	\N	\N	2026-08-28 12:35:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	527
143	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-27	f	\N	5	t	\N	0	2026-08-27 03:28:00+00	\N	\N	2026-08-27 11:25:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	477
144	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-21	f	\N	1	t	\N	32	2026-11-21 03:29:00+00	\N	\N	2026-11-21 12:01:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	512
145	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-20	f	\N	1	t	\N	0	2026-11-20 03:39:00+00	\N	\N	2026-11-20 11:35:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	476
146	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-19	f	\N	1	t	\N	34	2026-11-19 03:39:00+00	\N	\N	2026-11-19 12:13:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	514
147	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-18	f	\N	1	t	\N	86	2026-11-18 03:46:00+00	\N	\N	2026-11-18 13:12:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	566
148	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-16	f	\N	1	t	\N	0	2026-11-16 03:31:00+00	\N	\N	2026-11-16 11:25:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	474
149	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-14	f	\N	1	t	\N	9	2026-11-14 03:49:00+00	\N	\N	2026-11-14 11:58:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	489
150	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-13	f	\N	1	t	\N	0	2026-11-13 03:41:00+00	\N	\N	2026-11-13 11:40:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	479
151	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-12	f	\N	1	t	\N	25	2026-11-12 03:16:00+00	\N	\N	2026-11-12 11:41:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	505
152	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-11	f	\N	1	t	\N	73	2026-11-11 03:29:00+00	\N	\N	2026-11-11 12:42:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	553
153	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-10	f	\N	1	f	\N	55	2026-11-10 03:52:00+00	\N	\N	2026-11-10 12:47:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	535
154	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-09	f	\N	1	t	\N	17	2026-11-09 03:42:00+00	\N	\N	2026-11-09 11:59:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	497
155	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-07	f	\N	1	t	\N	48	2026-11-07 03:50:00+00	\N	\N	2026-11-07 12:38:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	528
156	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-06	f	\N	1	t	\N	44	2026-11-06 03:27:00+00	\N	\N	2026-11-06 12:11:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	524
157	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-05	f	\N	1	t	\N	36	2026-11-05 03:31:00+00	\N	\N	2026-11-05 12:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	516
158	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-04	f	\N	1	t	\N	77	2026-11-04 03:25:00+00	\N	\N	2026-11-04 12:42:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	557
159	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-03	f	\N	1	t	\N	0	2026-11-03 03:43:00+00	\N	\N	2026-11-03 11:34:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	471
160	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-02	f	\N	1	t	\N	0	2026-11-02 03:50:00+00	\N	\N	2026-11-02 11:45:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	475
161	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-31	f	\N	1	t	\N	95	2026-10-31 03:18:00+00	\N	\N	2026-10-31 12:53:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	575
162	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-30	f	\N	1	t	\N	49	2026-10-30 03:44:00+00	\N	\N	2026-10-30 12:33:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	529
163	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-29	f	\N	1	t	\N	61	2026-10-29 03:28:00+00	\N	\N	2026-10-29 12:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	541
164	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-28	f	\N	1	t	\N	42	2026-10-28 03:17:00+00	\N	\N	2026-10-28 11:59:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	522
165	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-27	f	\N	1	t	\N	68	2026-10-27 03:49:00+00	\N	\N	2026-10-27 12:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	548
166	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-26	f	\N	1	t	\N	63	2026-10-26 03:45:00+00	\N	\N	2026-10-26 12:48:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	543
167	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-24	f	\N	1	t	\N	92	2026-10-24 03:47:00+00	\N	\N	2026-10-24 13:19:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	572
168	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-23	f	\N	1	t	\N	54	2026-10-23 03:45:00+00	\N	\N	2026-10-23 12:39:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	534
169	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-22	f	\N	1	t	\N	22	2026-10-22 03:41:00+00	\N	\N	2026-10-22 12:03:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	502
170	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-21	f	\N	1	f	\N	58	2026-10-21 03:53:00+00	\N	\N	2026-10-21 12:51:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	538
171	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-20	f	\N	1	t	\N	29	2026-10-20 03:15:00+00	\N	\N	2026-10-20 11:44:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	509
172	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-19	f	\N	1	t	\N	61	2026-10-19 03:29:00+00	\N	\N	2026-10-19 12:30:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	541
173	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-17	f	\N	1	t	\N	0	2026-10-17 03:49:00+00	\N	\N	2026-10-17 11:42:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	473
174	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-16	f	\N	1	t	\N	86	2026-10-16 03:28:00+00	\N	\N	2026-10-16 12:54:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	566
175	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-15	f	\N	1	t	\N	1	2026-10-15 03:15:00+00	\N	\N	2026-10-15 11:16:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	481
176	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-14	f	\N	1	f	\N	0	2026-10-14 03:53:00+00	\N	\N	2026-10-14 11:52:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	479
177	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-12	f	\N	1	f	\N	0	2026-10-12 03:54:00+00	\N	\N	2026-10-12 11:54:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	480
178	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-10	f	\N	1	t	\N	99	2026-10-10 03:43:00+00	\N	\N	2026-10-10 13:22:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	579
179	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-08	f	\N	1	t	\N	99	2026-10-08 03:44:00+00	\N	\N	2026-10-08 13:23:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	579
180	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-07	f	\N	1	t	\N	88	2026-10-07 03:22:00+00	\N	\N	2026-10-07 12:50:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	568
181	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-06	f	\N	1	t	\N	66	2026-10-06 03:29:00+00	\N	\N	2026-10-06 12:35:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	546
182	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-05	f	\N	1	t	\N	70	2026-10-05 03:27:00+00	\N	\N	2026-10-05 12:37:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	550
183	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-03	f	\N	1	t	\N	0	2026-10-03 03:16:00+00	\N	\N	2026-10-03 11:14:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	478
184	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-30	f	\N	1	t	\N	13	2026-09-30 03:37:00+00	\N	\N	2026-09-30 11:50:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	493
185	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-29	f	\N	1	t	\N	72	2026-09-29 03:39:00+00	\N	\N	2026-09-29 12:51:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	552
186	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-28	f	\N	1	t	\N	14	2026-09-28 03:40:00+00	\N	\N	2026-09-28 11:54:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	494
187	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-25	f	\N	1	t	\N	26	2026-09-25 03:34:00+00	\N	\N	2026-09-25 12:00:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	506
188	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-24	f	\N	1	t	\N	84	2026-09-24 03:23:00+00	\N	\N	2026-09-24 12:47:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	564
189	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-23	f	\N	1	t	\N	0	2026-09-23 03:49:00+00	\N	\N	2026-09-23 11:42:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	473
190	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-22	f	\N	1	t	\N	57	2026-09-22 03:29:00+00	\N	\N	2026-09-22 12:26:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	537
191	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-21	f	\N	1	t	\N	79	2026-09-21 03:44:00+00	\N	\N	2026-09-21 13:03:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	559
192	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-19	f	\N	1	t	\N	19	2026-09-19 03:16:00+00	\N	\N	2026-09-19 11:35:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	499
193	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-18	f	\N	1	t	\N	99	2026-09-18 03:45:00+00	\N	\N	2026-09-18 13:24:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	579
194	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-17	f	\N	1	t	\N	22	2026-09-17 03:47:00+00	\N	\N	2026-09-17 12:09:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	502
195	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-16	f	\N	1	t	\N	0	2026-09-16 03:25:00+00	\N	\N	2026-09-16 11:19:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	474
196	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-15	f	\N	1	t	\N	88	2026-09-15 03:49:00+00	\N	\N	2026-09-15 13:17:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	568
197	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-14	f	\N	1	f	\N	83	2026-09-14 03:52:00+00	\N	\N	2026-09-14 13:15:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	563
198	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-12	f	\N	1	t	\N	9	2026-09-12 03:19:00+00	\N	\N	2026-09-12 11:28:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	489
199	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-11	f	\N	1	t	\N	68	2026-09-11 03:31:00+00	\N	\N	2026-09-11 12:39:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	548
200	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-10	f	\N	1	t	\N	85	2026-09-10 03:36:00+00	\N	\N	2026-09-10 13:01:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	565
201	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-09	f	\N	1	t	\N	8	2026-09-09 03:45:00+00	\N	\N	2026-09-09 11:53:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	488
202	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-08	f	\N	1	t	\N	93	2026-09-08 03:45:00+00	\N	\N	2026-09-08 13:18:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	573
203	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-07	f	\N	1	t	\N	22	2026-09-07 03:29:00+00	\N	\N	2026-09-07 11:51:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	502
204	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-05	f	\N	1	t	\N	33	2026-09-05 03:32:00+00	\N	\N	2026-09-05 12:05:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	513
205	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-04	f	\N	1	t	\N	20	2026-09-04 03:48:00+00	\N	\N	2026-09-04 12:08:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	500
206	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-03	f	\N	1	t	\N	7	2026-09-03 03:15:00+00	\N	\N	2026-09-03 11:22:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	487
207	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-02	f	\N	1	t	\N	50	2026-09-02 03:44:00+00	\N	\N	2026-09-02 12:34:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	530
208	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-01	f	\N	1	t	\N	0	2026-09-01 03:23:00+00	\N	\N	2026-09-01 06:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Site wiring and panel checks	t	t	Routine daily work completed	186
209	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-31	f	\N	1	t	\N	0	2026-08-31 03:40:00+00	\N	\N	2026-08-31 06:55:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Site wiring and panel checks	t	t	Routine daily work completed	195
210	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-29	f	\N	1	t	\N	62	2026-08-29 03:19:00+00	\N	\N	2026-08-29 12:21:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	542
211	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-28	f	\N	1	t	\N	90	2026-08-28 03:25:00+00	\N	\N	2026-08-28 12:55:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	570
212	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-27	f	\N	1	t	\N	82	2026-08-27 03:28:00+00	\N	\N	2026-08-27 12:50:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	562
213	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-26	f	\N	1	t	\N	59	2026-08-26 03:42:00+00	\N	\N	2026-08-26 12:41:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	539
214	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-25	f	\N	8	t	\N	11	2026-11-25 03:26:00+00	\N	\N	2026-11-25 11:37:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	491
215	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-23	f	\N	8	t	\N	99	2026-11-23 03:31:00+00	\N	\N	2026-11-23 13:10:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	579
216	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-21	f	\N	8	t	\N	79	2026-11-21 03:31:00+00	\N	\N	2026-11-21 12:50:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	559
217	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-20	f	\N	8	t	\N	0	2026-11-20 03:47:00+00	\N	\N	2026-11-20 07:24:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Cable laying and termination	t	t	Routine daily work completed	217
218	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-19	f	\N	8	t	\N	70	2026-11-19 03:47:00+00	\N	\N	2026-11-19 12:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	550
219	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-18	f	\N	8	t	\N	18	2026-11-18 03:16:00+00	\N	\N	2026-11-18 11:34:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	498
220	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-17	f	\N	8	t	\N	0	2026-11-17 03:33:00+00	\N	\N	2026-11-17 07:10:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Cable laying and termination	t	t	Routine daily work completed	217
221	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-16	f	\N	8	t	\N	19	2026-11-16 03:40:00+00	\N	\N	2026-11-16 11:59:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	499
222	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-14	f	\N	8	t	\N	0	2026-11-14 03:19:00+00	\N	\N	2026-11-14 11:10:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	471
223	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-13	f	\N	8	t	\N	1	2026-11-13 03:22:00+00	\N	\N	2026-11-13 11:23:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	481
224	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-12	f	\N	8	t	\N	55	2026-11-12 03:41:00+00	\N	\N	2026-11-12 12:36:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	535
225	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-11	f	\N	8	t	\N	0	2026-11-11 03:16:00+00	\N	\N	2026-11-11 11:06:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	470
226	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-10	f	\N	8	t	\N	25	2026-11-10 03:47:00+00	\N	\N	2026-11-10 12:12:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	505
227	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-09	f	\N	8	t	\N	49	2026-11-09 03:25:00+00	\N	\N	2026-11-09 12:14:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	529
228	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-07	f	\N	8	t	\N	49	2026-11-07 03:34:00+00	\N	\N	2026-11-07 12:23:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	529
229	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-06	f	\N	8	t	\N	74	2026-11-06 03:31:00+00	\N	\N	2026-11-06 12:45:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	554
230	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-05	f	\N	8	t	\N	37	2026-11-05 03:32:00+00	\N	\N	2026-11-05 12:09:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	517
231	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-04	f	\N	8	t	\N	65	2026-11-04 03:44:00+00	\N	\N	2026-11-04 12:49:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	545
232	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-03	f	\N	8	t	\N	58	2026-11-03 03:16:00+00	\N	\N	2026-11-03 12:14:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	538
233	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-02	f	\N	8	t	\N	0	2026-11-02 03:22:00+00	\N	\N	2026-11-02 11:16:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	474
234	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-31	f	\N	8	t	\N	5	2026-10-31 03:30:00+00	\N	\N	2026-10-31 11:35:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	485
235	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-30	f	\N	8	f	\N	40	2026-10-30 03:51:00+00	\N	\N	2026-10-30 12:31:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	520
236	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-29	f	\N	8	t	\N	6	2026-10-29 03:19:00+00	\N	\N	2026-10-29 11:25:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	486
237	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-28	f	\N	8	t	\N	80	2026-10-28 03:30:00+00	\N	\N	2026-10-28 12:50:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	560
238	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-27	f	\N	8	t	\N	68	2026-10-27 03:42:00+00	\N	\N	2026-10-27 12:50:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	548
239	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-26	f	\N	8	t	\N	62	2026-10-26 03:20:00+00	\N	\N	2026-10-26 12:22:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	542
240	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-24	f	\N	8	t	\N	41	2026-10-24 03:31:00+00	\N	\N	2026-10-24 12:12:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	521
241	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-23	f	\N	8	f	\N	26	2026-10-23 03:53:00+00	\N	\N	2026-10-23 12:19:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	506
242	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-21	f	\N	8	t	\N	92	2026-10-21 03:30:00+00	\N	\N	2026-10-21 13:02:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	572
243	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-20	f	\N	8	t	\N	25	2026-10-20 03:20:00+00	\N	\N	2026-10-20 11:45:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	505
244	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-19	f	\N	8	t	\N	25	2026-10-19 03:27:00+00	\N	\N	2026-10-19 11:52:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	505
245	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-17	f	\N	8	t	\N	65	2026-10-17 03:48:00+00	\N	\N	2026-10-17 12:53:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	545
246	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-16	f	\N	8	t	\N	18	2026-10-16 03:43:00+00	\N	\N	2026-10-16 12:01:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	498
247	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-15	f	\N	8	t	\N	4	2026-10-15 03:44:00+00	\N	\N	2026-10-15 11:48:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	484
248	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-14	f	\N	8	t	\N	65	2026-10-14 03:31:00+00	\N	\N	2026-10-14 12:36:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	545
249	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-13	f	\N	8	f	\N	12	2026-10-13 03:52:00+00	\N	\N	2026-10-13 12:04:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	492
250	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-12	f	\N	8	t	\N	41	2026-10-12 03:41:00+00	\N	\N	2026-10-12 12:22:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	521
251	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-10	f	\N	8	t	\N	75	2026-10-10 03:34:00+00	\N	\N	2026-10-10 12:49:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	555
252	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-08	f	\N	8	t	\N	28	2026-10-08 03:38:00+00	\N	\N	2026-10-08 12:06:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	508
253	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-07	f	\N	8	t	\N	40	2026-10-07 03:31:00+00	\N	\N	2026-10-07 12:11:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	520
254	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-06	f	\N	8	t	\N	57	2026-10-06 03:36:00+00	\N	\N	2026-10-06 12:33:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	537
255	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-03	f	\N	8	t	\N	30	2026-10-03 03:40:00+00	\N	\N	2026-10-03 12:10:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	510
256	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-30	f	\N	8	t	\N	94	2026-09-30 03:38:00+00	\N	\N	2026-09-30 13:12:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	574
257	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-29	f	\N	8	t	\N	70	2026-09-29 03:17:00+00	\N	\N	2026-09-29 12:27:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	550
258	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-28	f	\N	8	f	\N	73	2026-09-28 03:54:00+00	\N	\N	2026-09-28 13:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	553
259	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-26	f	\N	8	t	\N	23	2026-09-26 03:26:00+00	\N	\N	2026-09-26 11:49:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	503
260	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-25	f	\N	8	t	\N	42	2026-09-25 03:15:00+00	\N	\N	2026-09-25 11:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	522
261	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-24	f	\N	8	t	\N	7	2026-09-24 03:50:00+00	\N	\N	2026-09-24 11:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	487
262	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-23	f	\N	8	t	\N	55	2026-09-23 03:21:00+00	\N	\N	2026-09-23 12:16:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	535
263	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-22	f	\N	8	t	\N	0	2026-09-22 03:33:00+00	\N	\N	2026-09-22 11:32:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	479
264	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-18	f	\N	8	f	\N	43	2026-09-18 03:54:00+00	\N	\N	2026-09-18 12:37:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	523
265	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-17	f	\N	8	t	\N	47	2026-09-17 03:34:00+00	\N	\N	2026-09-17 12:21:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	527
266	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-16	f	\N	8	t	\N	50	2026-09-16 03:50:00+00	\N	\N	2026-09-16 12:40:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	530
267	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-15	f	\N	8	t	\N	22	2026-09-15 03:17:00+00	\N	\N	2026-09-15 11:39:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	502
268	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-14	f	\N	8	t	\N	67	2026-09-14 03:45:00+00	\N	\N	2026-09-14 12:52:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	547
269	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-12	f	\N	8	t	\N	55	2026-09-12 03:49:00+00	\N	\N	2026-09-12 12:44:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	535
270	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-11	f	\N	8	t	\N	0	2026-09-11 03:42:00+00	\N	\N	2026-09-11 11:37:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	475
271	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-10	f	\N	8	t	\N	64	2026-09-10 03:49:00+00	\N	\N	2026-09-10 12:53:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	544
272	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-09	f	\N	8	t	\N	59	2026-09-09 03:36:00+00	\N	\N	2026-09-09 12:35:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	539
273	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-08	f	\N	8	t	\N	76	2026-09-08 03:33:00+00	\N	\N	2026-09-08 12:49:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	556
274	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-07	f	\N	8	t	\N	0	2026-09-07 03:30:00+00	\N	\N	2026-09-07 11:28:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	478
275	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-05	f	\N	8	t	\N	71	2026-09-05 03:24:00+00	\N	\N	2026-09-05 12:35:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	551
276	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-03	f	\N	8	t	\N	82	2026-09-03 03:45:00+00	\N	\N	2026-09-03 13:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	562
277	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-02	f	\N	8	t	\N	29	2026-09-02 03:41:00+00	\N	\N	2026-09-02 12:10:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	509
278	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-01	f	\N	8	t	\N	54	2026-09-01 03:28:00+00	\N	\N	2026-09-01 12:22:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	534
279	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-31	f	\N	8	t	\N	94	2026-08-31 03:44:00+00	\N	\N	2026-08-31 13:18:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	574
280	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-29	f	\N	8	t	\N	76	2026-08-29 03:33:00+00	\N	\N	2026-08-29 12:49:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	556
281	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-28	f	\N	8	t	\N	13	2026-08-28 03:47:00+00	\N	\N	2026-08-28 12:00:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	493
282	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-27	f	\N	8	t	\N	85	2026-08-27 03:49:00+00	\N	\N	2026-08-27 13:14:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	565
283	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-26	f	\N	8	t	\N	14	2026-08-26 03:43:00+00	\N	\N	2026-08-26 11:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	494
284	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-24	f	\N	7	t	\N	0	2026-11-24 03:38:00+00	\N	\N	2026-11-24 11:32:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	474
285	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-23	f	\N	7	f	\N	0	2026-11-23 03:51:00+00	\N	\N	2026-11-23 11:48:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	477
286	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-21	f	\N	7	f	\N	64	2026-11-21 03:53:00+00	\N	\N	2026-11-21 12:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	544
287	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-20	f	\N	7	t	\N	71	2026-11-20 03:18:00+00	\N	\N	2026-11-20 12:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	551
288	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-19	f	\N	7	f	\N	98	2026-11-19 03:52:00+00	\N	\N	2026-11-19 13:30:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	578
289	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-18	f	\N	7	t	\N	46	2026-11-18 03:44:00+00	\N	\N	2026-11-18 12:30:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	526
290	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-17	f	\N	7	t	\N	86	2026-11-17 03:17:00+00	\N	\N	2026-11-17 12:43:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	566
291	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-16	f	\N	7	t	\N	92	2026-11-16 03:48:00+00	\N	\N	2026-11-16 13:20:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	572
292	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-14	f	\N	7	t	\N	19	2026-11-14 03:42:00+00	\N	\N	2026-11-14 12:01:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	499
293	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-13	f	\N	7	t	\N	2	2026-11-13 03:36:00+00	\N	\N	2026-11-13 11:38:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	482
294	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-12	f	\N	7	t	\N	56	2026-11-12 03:42:00+00	\N	\N	2026-11-12 12:38:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	536
295	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-11	f	\N	7	t	\N	29	2026-11-11 03:28:00+00	\N	\N	2026-11-11 11:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	509
296	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-10	f	\N	7	t	\N	40	2026-11-10 03:25:00+00	\N	\N	2026-11-10 12:05:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	520
297	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-09	f	\N	7	t	\N	2	2026-11-09 03:45:00+00	\N	\N	2026-11-09 11:47:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	482
298	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-07	f	\N	7	t	\N	44	2026-11-07 03:49:00+00	\N	\N	2026-11-07 12:33:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	524
299	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-06	f	\N	7	t	\N	13	2026-11-06 03:33:00+00	\N	\N	2026-11-06 11:46:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	493
300	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-05	f	\N	7	t	\N	1	2026-11-05 03:45:00+00	\N	\N	2026-11-05 11:46:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	481
301	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-04	f	\N	7	t	\N	93	2026-11-04 03:16:00+00	\N	\N	2026-11-04 12:49:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	573
302	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-03	f	\N	7	t	\N	76	2026-11-03 03:40:00+00	\N	\N	2026-11-03 12:56:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	556
303	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-02	f	\N	7	t	\N	0	2026-11-02 03:20:00+00	\N	\N	2026-11-02 11:12:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	472
304	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-31	f	\N	7	t	\N	70	2026-10-31 03:50:00+00	\N	\N	2026-10-31 13:00:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	550
305	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-30	f	\N	7	t	\N	2	2026-10-30 03:43:00+00	\N	\N	2026-10-30 11:45:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	482
306	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-29	f	\N	7	t	\N	58	2026-10-29 03:37:00+00	\N	\N	2026-10-29 12:35:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	538
307	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-28	f	\N	7	t	\N	8	2026-10-28 03:30:00+00	\N	\N	2026-10-28 11:38:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	488
308	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-26	f	\N	7	t	\N	93	2026-10-26 03:31:00+00	\N	\N	2026-10-26 13:04:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	573
309	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-24	f	\N	7	t	\N	57	2026-10-24 03:30:00+00	\N	\N	2026-10-24 12:27:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	537
310	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-23	f	\N	7	t	\N	48	2026-10-23 03:16:00+00	\N	\N	2026-10-23 12:04:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	528
311	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-22	f	\N	7	t	\N	86	2026-10-22 03:34:00+00	\N	\N	2026-10-22 13:00:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	566
312	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-21	f	\N	7	t	\N	86	2026-10-21 03:34:00+00	\N	\N	2026-10-21 13:00:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	566
313	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-20	f	\N	7	t	\N	0	2026-10-20 03:36:00+00	\N	\N	2026-10-20 11:35:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	479
314	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-19	f	\N	7	t	\N	52	2026-10-19 03:15:00+00	\N	\N	2026-10-19 12:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	532
315	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-17	f	\N	7	t	\N	40	2026-10-17 03:34:00+00	\N	\N	2026-10-17 12:14:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	520
316	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-16	f	\N	7	t	\N	99	2026-10-16 03:49:00+00	\N	\N	2026-10-16 13:28:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	579
317	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-15	f	\N	7	f	\N	35	2026-10-15 03:54:00+00	\N	\N	2026-10-15 12:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	515
318	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-13	f	\N	7	t	\N	0	2026-10-13 03:35:00+00	\N	\N	2026-10-13 11:27:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	472
319	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-12	f	\N	7	t	\N	15	2026-10-12 03:34:00+00	\N	\N	2026-10-12 11:49:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	495
320	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-10	f	\N	7	t	\N	62	2026-10-10 03:34:00+00	\N	\N	2026-10-10 12:36:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	542
321	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-09	f	\N	7	t	\N	29	2026-10-09 03:46:00+00	\N	\N	2026-10-09 12:15:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	509
322	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-08	f	\N	7	t	\N	75	2026-10-08 03:49:00+00	\N	\N	2026-10-08 13:04:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	555
323	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-07	f	\N	7	f	\N	69	2026-10-07 03:53:00+00	\N	\N	2026-10-07 13:02:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	549
324	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-06	f	\N	7	t	\N	97	2026-10-06 03:48:00+00	\N	\N	2026-10-06 13:25:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	577
325	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-05	f	\N	7	f	\N	0	2026-10-05 03:52:00+00	\N	\N	2026-10-05 06:56:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Site wiring and panel checks	t	t	Routine daily work completed	184
326	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-03	f	\N	7	t	\N	22	2026-10-03 03:37:00+00	\N	\N	2026-10-03 11:59:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	502
327	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-01	f	\N	7	t	\N	0	2026-10-01 03:42:00+00	\N	\N	2026-10-01 07:26:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Cable laying and termination	t	t	Routine daily work completed	224
328	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-30	f	\N	7	t	\N	0	2026-09-30 03:34:00+00	\N	\N	2026-09-30 11:27:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	473
329	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-29	f	\N	7	t	\N	28	2026-09-29 03:46:00+00	\N	\N	2026-09-29 12:14:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	508
330	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-28	f	\N	7	t	\N	0	2026-09-28 03:19:00+00	\N	\N	2026-09-28 11:13:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	474
331	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-24	f	\N	7	t	\N	99	2026-09-24 03:31:00+00	\N	\N	2026-09-24 13:10:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	579
332	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-23	f	\N	7	f	\N	87	2026-09-23 03:51:00+00	\N	\N	2026-09-23 13:18:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	567
333	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-22	f	\N	7	t	\N	58	2026-09-22 03:16:00+00	\N	\N	2026-09-22 12:14:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	538
334	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-21	f	\N	7	t	\N	5	2026-09-21 03:16:00+00	\N	\N	2026-09-21 11:21:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	485
335	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-19	f	\N	7	t	\N	49	2026-09-19 03:36:00+00	\N	\N	2026-09-19 12:25:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	529
336	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-18	f	\N	7	f	\N	3	2026-09-18 03:52:00+00	\N	\N	2026-09-18 11:55:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	483
337	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-17	f	\N	7	t	\N	0	2026-09-17 03:23:00+00	\N	\N	2026-09-17 07:08:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Cable laying and termination	t	t	Routine daily work completed	225
338	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-16	f	\N	7	f	\N	80	2026-09-16 03:53:00+00	\N	\N	2026-09-16 13:13:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	560
339	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-15	f	\N	7	f	\N	55	2026-09-15 03:53:00+00	\N	\N	2026-09-15 12:48:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	535
340	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-14	f	\N	7	t	\N	0	2026-09-14 03:26:00+00	\N	\N	2026-09-14 11:16:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	470
341	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-11	f	\N	7	t	\N	22	2026-09-11 03:22:00+00	\N	\N	2026-09-11 11:44:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	502
342	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-10	f	\N	7	f	\N	24	2026-09-10 03:54:00+00	\N	\N	2026-09-10 12:18:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	504
343	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-09	f	\N	7	t	\N	93	2026-09-09 03:37:00+00	\N	\N	2026-09-09 13:10:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	573
344	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-08	f	\N	7	t	\N	78	2026-09-08 03:18:00+00	\N	\N	2026-09-08 12:36:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	558
345	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-07	f	\N	7	t	\N	60	2026-09-07 03:44:00+00	\N	\N	2026-09-07 12:44:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	540
346	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-05	f	\N	7	t	\N	49	2026-09-05 03:43:00+00	\N	\N	2026-09-05 12:32:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	529
347	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-04	f	\N	7	t	\N	57	2026-09-04 03:43:00+00	\N	\N	2026-09-04 12:40:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	537
348	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-03	f	\N	7	t	\N	25	2026-09-03 03:15:00+00	\N	\N	2026-09-03 11:40:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	505
349	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-02	f	\N	7	t	\N	84	2026-09-02 03:18:00+00	\N	\N	2026-09-02 12:42:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	564
350	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-01	f	\N	7	t	\N	33	2026-09-01 03:38:00+00	\N	\N	2026-09-01 12:11:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	513
351	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-31	f	\N	7	t	\N	65	2026-08-31 03:25:00+00	\N	\N	2026-08-31 12:30:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	545
352	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-29	f	\N	7	t	\N	73	2026-08-29 03:24:00+00	\N	\N	2026-08-29 12:37:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	553
353	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-28	f	\N	7	t	\N	0	2026-08-28 03:24:00+00	\N	\N	2026-08-28 11:15:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	471
354	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-27	f	\N	7	t	\N	0	2026-08-27 03:35:00+00	\N	\N	2026-08-27 11:31:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	476
355	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-26	f	\N	7	f	\N	1	2026-08-26 03:51:00+00	\N	\N	2026-08-26 11:52:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	481
356	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-25	f	\N	2	t	\N	78	2026-11-25 03:36:00+00	\N	\N	2026-11-25 12:54:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	558
357	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-24	f	\N	2	t	\N	1	2026-11-24 03:35:00+00	\N	\N	2026-11-24 11:36:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	481
358	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-23	f	\N	2	t	\N	74	2026-11-23 03:18:00+00	\N	\N	2026-11-23 12:32:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	554
359	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-21	f	\N	2	t	\N	17	2026-11-21 03:46:00+00	\N	\N	2026-11-21 12:03:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	497
360	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-20	f	\N	2	f	\N	38	2026-11-20 03:53:00+00	\N	\N	2026-11-20 12:31:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	518
361	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-19	f	\N	2	t	\N	89	2026-11-19 03:30:00+00	\N	\N	2026-11-19 12:59:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	569
362	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-18	f	\N	2	t	\N	7	2026-11-18 03:42:00+00	\N	\N	2026-11-18 11:49:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	487
363	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-17	f	\N	2	t	\N	52	2026-11-17 03:20:00+00	\N	\N	2026-11-17 12:12:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	532
364	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-16	f	\N	2	t	\N	47	2026-11-16 03:37:00+00	\N	\N	2026-11-16 12:24:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	527
365	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-14	f	\N	2	t	\N	72	2026-11-14 03:47:00+00	\N	\N	2026-11-14 12:59:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	552
366	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-13	f	\N	2	t	\N	85	2026-11-13 03:19:00+00	\N	\N	2026-11-13 12:44:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	565
367	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-12	f	\N	2	t	\N	35	2026-11-12 03:48:00+00	\N	\N	2026-11-12 12:23:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	515
368	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-11	f	\N	2	t	\N	70	2026-11-11 03:50:00+00	\N	\N	2026-11-11 13:00:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	550
369	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-10	f	\N	2	t	\N	83	2026-11-10 03:31:00+00	\N	\N	2026-11-10 12:54:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	563
370	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-09	f	\N	2	t	\N	33	2026-11-09 03:24:00+00	\N	\N	2026-11-09 11:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	513
371	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-07	f	\N	2	t	\N	0	2026-11-07 03:42:00+00	\N	\N	2026-11-07 11:38:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	476
372	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-06	f	\N	2	t	\N	84	2026-11-06 03:37:00+00	\N	\N	2026-11-06 13:01:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	564
373	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-05	f	\N	2	t	\N	76	2026-11-05 03:22:00+00	\N	\N	2026-11-05 12:38:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	556
374	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-04	f	\N	2	t	\N	81	2026-11-04 03:32:00+00	\N	\N	2026-11-04 12:53:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	561
375	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-03	f	\N	2	t	\N	67	2026-11-03 03:40:00+00	\N	\N	2026-11-03 12:47:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	547
376	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-02	f	\N	2	t	\N	19	2026-11-02 03:22:00+00	\N	\N	2026-11-02 11:41:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	499
377	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-31	f	\N	2	t	\N	93	2026-10-31 03:15:00+00	\N	\N	2026-10-31 12:48:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	573
378	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-30	f	\N	2	t	\N	87	2026-10-30 03:45:00+00	\N	\N	2026-10-30 13:12:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	567
379	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-28	f	\N	2	t	\N	3	2026-10-28 03:32:00+00	\N	\N	2026-10-28 11:35:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	483
380	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-26	f	\N	2	t	\N	49	2026-10-26 03:49:00+00	\N	\N	2026-10-26 12:38:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	529
381	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-24	f	\N	2	t	\N	46	2026-10-24 03:44:00+00	\N	\N	2026-10-24 12:30:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	526
382	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-23	f	\N	2	t	\N	74	2026-10-23 03:37:00+00	\N	\N	2026-10-23 12:51:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	554
383	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-22	f	\N	2	t	\N	30	2026-10-22 03:24:00+00	\N	\N	2026-10-22 11:54:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	510
384	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-21	f	\N	2	t	\N	0	2026-10-21 03:17:00+00	\N	\N	2026-10-21 11:17:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	480
385	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-20	f	\N	2	t	\N	97	2026-10-20 03:47:00+00	\N	\N	2026-10-20 13:24:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	577
386	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-19	f	\N	2	t	\N	37	2026-10-19 03:40:00+00	\N	\N	2026-10-19 12:17:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	517
387	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-18	f	\N	2	t	\N	3	2026-10-18 03:37:00+00	\N	\N	2026-10-18 11:40:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	483
388	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-17	f	\N	2	f	\N	83	2026-10-17 03:51:00+00	\N	\N	2026-10-17 13:14:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	563
389	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-16	f	\N	2	t	\N	49	2026-10-16 03:43:00+00	\N	\N	2026-10-16 12:32:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	529
390	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-15	f	\N	2	f	\N	81	2026-10-15 03:54:00+00	\N	\N	2026-10-15 13:15:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	561
391	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-14	f	\N	2	t	\N	70	2026-10-14 03:41:00+00	\N	\N	2026-10-14 12:51:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	550
392	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-13	f	\N	2	t	\N	67	2026-10-13 03:21:00+00	\N	\N	2026-10-13 12:28:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	547
393	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-12	f	\N	2	t	\N	67	2026-10-12 03:15:00+00	\N	\N	2026-10-12 12:22:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	547
394	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-10	f	\N	2	t	\N	22	2026-10-10 03:34:00+00	\N	\N	2026-10-10 11:56:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	502
395	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-09	f	\N	2	t	\N	2	2026-10-09 03:38:00+00	\N	\N	2026-10-09 11:40:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	482
396	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-08	f	\N	2	t	\N	11	2026-10-08 03:43:00+00	\N	\N	2026-10-08 11:54:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	491
397	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-07	f	\N	2	t	\N	99	2026-10-07 03:23:00+00	\N	\N	2026-10-07 13:02:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	579
398	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-06	f	\N	2	t	\N	79	2026-10-06 03:45:00+00	\N	\N	2026-10-06 13:04:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	559
399	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-05	f	\N	2	t	\N	8	2026-10-05 03:16:00+00	\N	\N	2026-10-05 11:24:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	488
400	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-03	f	\N	2	t	\N	0	2026-10-03 03:22:00+00	\N	\N	2026-10-03 06:23:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Site wiring and panel checks	t	t	Routine daily work completed	181
401	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-01	f	\N	2	t	\N	75	2026-10-01 03:16:00+00	\N	\N	2026-10-01 12:31:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	555
402	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-30	f	\N	2	t	\N	79	2026-09-30 03:29:00+00	\N	\N	2026-09-30 12:48:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	559
403	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-29	f	\N	2	t	\N	52	2026-09-29 03:19:00+00	\N	\N	2026-09-29 12:11:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	532
404	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-28	f	\N	2	t	\N	61	2026-09-28 03:47:00+00	\N	\N	2026-09-28 12:48:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	541
405	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-27	f	\N	2	t	\N	27	2026-09-27 03:45:00+00	\N	\N	2026-09-27 12:12:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	507
406	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-26	f	\N	2	t	\N	58	2026-09-26 03:36:00+00	\N	\N	2026-09-26 12:34:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	538
407	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-25	f	\N	2	t	\N	78	2026-09-25 03:39:00+00	\N	\N	2026-09-25 12:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	558
408	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-24	f	\N	2	t	\N	0	2026-09-24 03:23:00+00	\N	\N	2026-09-24 06:43:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Motor maintenance and testing	t	t	Routine daily work completed	200
409	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-23	f	\N	2	t	\N	6	2026-09-23 03:44:00+00	\N	\N	2026-09-23 11:50:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	486
410	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-22	f	\N	2	t	\N	43	2026-09-22 03:33:00+00	\N	\N	2026-09-22 12:16:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	523
411	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-21	f	\N	2	t	\N	44	2026-09-21 03:24:00+00	\N	\N	2026-09-21 12:08:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	524
412	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-19	f	\N	2	f	\N	0	2026-09-19 03:53:00+00	\N	\N	2026-09-19 11:45:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	472
413	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-18	f	\N	2	f	\N	19	2026-09-18 03:52:00+00	\N	\N	2026-09-18 12:11:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	499
414	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-17	f	\N	2	t	\N	98	2026-09-17 03:29:00+00	\N	\N	2026-09-17 13:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	578
415	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-16	f	\N	2	t	\N	66	2026-09-16 03:22:00+00	\N	\N	2026-09-16 12:28:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	546
416	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-15	f	\N	2	t	\N	98	2026-09-15 03:29:00+00	\N	\N	2026-09-15 13:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	578
417	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-14	f	\N	2	t	\N	36	2026-09-14 03:34:00+00	\N	\N	2026-09-14 12:10:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	516
418	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-12	f	\N	2	t	\N	42	2026-09-12 03:19:00+00	\N	\N	2026-09-12 12:01:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	522
419	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-11	f	\N	2	t	\N	3	2026-09-11 03:50:00+00	\N	\N	2026-09-11 11:53:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	483
420	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-10	f	\N	2	t	\N	0	2026-09-10 03:33:00+00	\N	\N	2026-09-10 11:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	476
421	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-09	f	\N	2	t	\N	5	2026-09-09 03:21:00+00	\N	\N	2026-09-09 11:26:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	485
422	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-08	f	\N	2	t	\N	0	2026-09-08 03:19:00+00	\N	\N	2026-09-08 11:11:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	472
423	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-07	f	\N	2	t	\N	73	2026-09-07 03:21:00+00	\N	\N	2026-09-07 12:34:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	553
424	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-05	f	\N	2	t	\N	86	2026-09-05 03:25:00+00	\N	\N	2026-09-05 12:51:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	566
425	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-04	f	\N	2	t	\N	0	2026-09-04 03:27:00+00	\N	\N	2026-09-04 11:25:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	478
426	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-03	f	\N	2	t	\N	36	2026-09-03 03:41:00+00	\N	\N	2026-09-03 12:17:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	516
427	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-02	f	\N	2	t	\N	0	2026-09-02 03:40:00+00	\N	\N	2026-09-02 11:36:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	476
428	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-01	f	\N	2	t	\N	96	2026-09-01 03:44:00+00	\N	\N	2026-09-01 13:20:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	576
429	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-31	f	\N	2	f	\N	55	2026-08-31 03:53:00+00	\N	\N	2026-08-31 12:48:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	535
430	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-29	f	\N	2	t	\N	9	2026-08-29 03:44:00+00	\N	\N	2026-08-29 11:53:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	489
431	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-28	f	\N	2	t	\N	57	2026-08-28 03:30:00+00	\N	\N	2026-08-28 12:27:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	537
432	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-27	f	\N	2	t	\N	41	2026-08-27 03:33:00+00	\N	\N	2026-08-27 12:14:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	521
433	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-26	f	\N	2	t	\N	81	2026-08-26 03:22:00+00	\N	\N	2026-08-26 12:43:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	561
434	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-25	f	\N	4	t	\N	49	2026-11-25 03:20:00+00	\N	\N	2026-11-25 12:09:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	529
435	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-24	f	\N	4	f	\N	89	2026-11-24 03:54:00+00	\N	\N	2026-11-24 13:23:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	569
436	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-23	f	\N	4	t	\N	20	2026-11-23 03:27:00+00	\N	\N	2026-11-23 11:47:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	500
437	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-21	f	\N	4	t	\N	25	2026-11-21 03:40:00+00	\N	\N	2026-11-21 12:05:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	505
438	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-20	f	\N	4	t	\N	65	2026-11-20 03:20:00+00	\N	\N	2026-11-20 12:25:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	545
439	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-18	f	\N	4	t	\N	19	2026-11-18 03:37:00+00	\N	\N	2026-11-18 11:56:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	499
440	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-17	f	\N	4	t	\N	85	2026-11-17 03:17:00+00	\N	\N	2026-11-17 12:42:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	565
441	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-16	f	\N	4	t	\N	87	2026-11-16 03:48:00+00	\N	\N	2026-11-16 13:15:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	567
442	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-14	f	\N	4	t	\N	6	2026-11-14 03:22:00+00	\N	\N	2026-11-14 11:28:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	486
443	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-13	f	\N	4	t	\N	23	2026-11-13 03:36:00+00	\N	\N	2026-11-13 11:59:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	503
444	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-12	f	\N	4	t	\N	71	2026-11-12 03:17:00+00	\N	\N	2026-11-12 12:28:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	551
445	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-11	f	\N	4	t	\N	96	2026-11-11 03:42:00+00	\N	\N	2026-11-11 13:18:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	576
446	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-10	f	\N	4	t	\N	12	2026-11-10 03:39:00+00	\N	\N	2026-11-10 11:51:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	492
447	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-09	f	\N	4	t	\N	95	2026-11-09 03:31:00+00	\N	\N	2026-11-09 13:06:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	575
448	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-07	f	\N	4	t	\N	14	2026-11-07 03:15:00+00	\N	\N	2026-11-07 11:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	494
449	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-06	f	\N	4	t	\N	99	2026-11-06 03:48:00+00	\N	\N	2026-11-06 13:27:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	579
450	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-05	f	\N	4	t	\N	18	2026-11-05 03:26:00+00	\N	\N	2026-11-05 11:44:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	498
451	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-04	f	\N	4	t	\N	53	2026-11-04 03:37:00+00	\N	\N	2026-11-04 12:30:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	533
452	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-03	f	\N	4	t	\N	68	2026-11-03 03:31:00+00	\N	\N	2026-11-03 12:39:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	548
453	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-02	f	\N	4	t	\N	0	2026-11-02 03:16:00+00	\N	\N	2026-11-02 11:16:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	480
454	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-31	f	\N	4	t	\N	56	2026-10-31 03:33:00+00	\N	\N	2026-10-31 12:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	536
455	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-30	f	\N	4	t	\N	12	2026-10-30 03:40:00+00	\N	\N	2026-10-30 11:52:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	492
456	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-29	f	\N	4	t	\N	64	2026-10-29 03:15:00+00	\N	\N	2026-10-29 12:19:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	544
457	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-28	f	\N	4	t	\N	84	2026-10-28 03:28:00+00	\N	\N	2026-10-28 12:52:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	564
458	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-27	f	\N	4	t	\N	87	2026-10-27 03:31:00+00	\N	\N	2026-10-27 12:58:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	567
459	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-26	f	\N	4	t	\N	50	2026-10-26 03:44:00+00	\N	\N	2026-10-26 12:34:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	530
460	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-24	f	\N	4	t	\N	52	2026-10-24 03:49:00+00	\N	\N	2026-10-24 12:41:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	532
461	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-23	f	\N	4	t	\N	73	2026-10-23 03:44:00+00	\N	\N	2026-10-23 12:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	553
462	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-22	f	\N	4	t	\N	54	2026-10-22 03:41:00+00	\N	\N	2026-10-22 12:35:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	534
463	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-21	f	\N	4	t	\N	0	2026-10-21 03:26:00+00	\N	\N	2026-10-21 11:21:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	475
464	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-20	f	\N	4	t	\N	0	2026-10-20 03:16:00+00	\N	\N	2026-10-20 11:16:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	480
465	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-19	f	\N	4	t	\N	70	2026-10-19 03:29:00+00	\N	\N	2026-10-19 12:39:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	550
466	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-17	f	\N	4	t	\N	1	2026-10-17 03:21:00+00	\N	\N	2026-10-17 11:22:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	481
467	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-16	f	\N	4	t	\N	97	2026-10-16 03:19:00+00	\N	\N	2026-10-16 12:56:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	577
468	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-15	f	\N	4	t	\N	7	2026-10-15 03:16:00+00	\N	\N	2026-10-15 11:23:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	487
469	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-14	f	\N	4	t	\N	60	2026-10-14 03:37:00+00	\N	\N	2026-10-14 12:37:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	540
470	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-13	f	\N	4	t	\N	32	2026-10-13 03:19:00+00	\N	\N	2026-10-13 11:51:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	512
471	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-12	f	\N	4	t	\N	4	2026-10-12 03:16:00+00	\N	\N	2026-10-12 11:20:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	484
472	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-10	f	\N	4	t	\N	87	2026-10-10 03:37:00+00	\N	\N	2026-10-10 13:04:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	567
473	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-09	f	\N	4	t	\N	68	2026-10-09 03:20:00+00	\N	\N	2026-10-09 12:28:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	548
474	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-08	f	\N	4	t	\N	25	2026-10-08 03:18:00+00	\N	\N	2026-10-08 11:43:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	505
475	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-06	f	\N	4	t	\N	17	2026-10-06 03:16:00+00	\N	\N	2026-10-06 11:33:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	497
476	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-05	f	\N	4	t	\N	85	2026-10-05 03:19:00+00	\N	\N	2026-10-05 12:44:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	565
477	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-03	f	\N	4	t	\N	88	2026-10-03 03:33:00+00	\N	\N	2026-10-03 13:01:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	568
478	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-01	f	\N	4	t	\N	0	2026-10-01 03:35:00+00	\N	\N	2026-10-01 11:30:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	475
479	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-30	f	\N	4	t	\N	0	2026-09-30 03:31:00+00	\N	\N	2026-09-30 07:13:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Cable laying and termination	t	t	Routine daily work completed	222
480	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-29	f	\N	4	t	\N	0	2026-09-29 03:24:00+00	\N	\N	2026-09-29 11:19:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	475
481	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-28	f	\N	4	t	\N	69	2026-09-28 03:44:00+00	\N	\N	2026-09-28 12:53:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	549
482	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-26	f	\N	4	t	\N	74	2026-09-26 03:39:00+00	\N	\N	2026-09-26 12:53:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	554
483	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-24	f	\N	4	t	\N	99	2026-09-24 03:25:00+00	\N	\N	2026-09-24 13:04:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	579
484	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-22	f	\N	4	t	\N	85	2026-09-22 03:32:00+00	\N	\N	2026-09-22 12:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	565
485	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-21	f	\N	4	t	\N	38	2026-09-21 03:36:00+00	\N	\N	2026-09-21 12:14:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	518
486	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-19	f	\N	4	t	\N	88	2026-09-19 03:30:00+00	\N	\N	2026-09-19 12:58:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	568
487	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-18	f	\N	4	t	\N	81	2026-09-18 03:37:00+00	\N	\N	2026-09-18 12:58:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	561
488	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-17	f	\N	4	t	\N	7	2026-09-17 03:23:00+00	\N	\N	2026-09-17 11:30:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	487
489	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-16	f	\N	4	t	\N	31	2026-09-16 03:24:00+00	\N	\N	2026-09-16 11:55:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	511
490	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-15	f	\N	4	t	\N	0	2026-09-15 03:21:00+00	\N	\N	2026-09-15 11:19:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	478
491	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-14	f	\N	4	t	\N	7	2026-09-14 03:22:00+00	\N	\N	2026-09-14 11:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	487
492	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-12	f	\N	4	t	\N	61	2026-09-12 03:33:00+00	\N	\N	2026-09-12 12:34:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	541
493	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-11	f	\N	4	t	\N	88	2026-09-11 03:16:00+00	\N	\N	2026-09-11 12:44:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	568
494	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-10	f	\N	4	t	\N	65	2026-09-10 03:34:00+00	\N	\N	2026-09-10 12:39:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	545
495	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-09	f	\N	4	t	\N	83	2026-09-09 03:26:00+00	\N	\N	2026-09-09 12:49:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	563
496	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-08	f	\N	4	t	\N	63	2026-09-08 03:42:00+00	\N	\N	2026-09-08 12:45:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	543
497	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-07	f	\N	4	t	\N	96	2026-09-07 03:30:00+00	\N	\N	2026-09-07 13:06:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	576
498	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-05	f	\N	4	t	\N	76	2026-09-05 03:33:00+00	\N	\N	2026-09-05 12:49:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	556
499	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-04	f	\N	4	t	\N	0	2026-09-04 03:50:00+00	\N	\N	2026-09-04 11:46:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	476
500	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-03	f	\N	4	t	\N	0	2026-09-03 03:24:00+00	\N	\N	2026-09-03 07:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Cable laying and termination	t	t	Routine daily work completed	223
501	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-02	f	\N	4	t	\N	99	2026-09-02 03:40:00+00	\N	\N	2026-09-02 13:19:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	579
502	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-01	f	\N	4	t	\N	86	2026-09-01 03:17:00+00	\N	\N	2026-09-01 12:43:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	566
503	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-31	f	\N	4	t	\N	0	2026-08-31 03:18:00+00	\N	\N	2026-08-31 07:00:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Cable laying and termination	t	t	Routine daily work completed	222
504	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-29	f	\N	4	t	\N	0	2026-08-29 03:15:00+00	\N	\N	2026-08-29 11:14:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	479
505	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-28	f	\N	4	t	\N	90	2026-08-28 03:33:00+00	\N	\N	2026-08-28 13:03:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	570
506	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-27	f	\N	4	t	\N	41	2026-08-27 03:36:00+00	\N	\N	2026-08-27 12:17:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	521
507	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-26	f	\N	4	t	\N	8	2026-08-26 03:49:00+00	\N	\N	2026-08-26 11:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	488
508	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-25	f	\N	3	t	\N	63	2026-11-25 03:41:00+00	\N	\N	2026-11-25 12:44:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	543
509	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-24	f	\N	3	t	\N	59	2026-11-24 03:39:00+00	\N	\N	2026-11-24 12:38:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	539
510	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-23	f	\N	3	t	\N	64	2026-11-23 03:45:00+00	\N	\N	2026-11-23 12:49:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	544
511	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-21	f	\N	3	t	\N	19	2026-11-21 03:47:00+00	\N	\N	2026-11-21 12:06:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	499
512	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-20	f	\N	3	t	\N	25	2026-11-20 03:31:00+00	\N	\N	2026-11-20 11:56:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	505
513	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-19	f	\N	3	t	\N	0	2026-11-19 03:29:00+00	\N	\N	2026-11-19 11:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	480
514	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-18	f	\N	3	t	\N	37	2026-11-18 03:40:00+00	\N	\N	2026-11-18 12:17:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	517
515	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-17	f	\N	3	t	\N	22	2026-11-17 03:44:00+00	\N	\N	2026-11-17 12:06:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	502
516	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-16	f	\N	3	t	\N	0	2026-11-16 03:47:00+00	\N	\N	2026-11-16 11:37:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	470
517	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-14	f	\N	3	t	\N	25	2026-11-14 03:45:00+00	\N	\N	2026-11-14 12:10:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	505
518	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-13	f	\N	3	t	\N	0	2026-11-13 03:29:00+00	\N	\N	2026-11-13 11:21:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	472
519	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-12	f	\N	3	t	\N	0	2026-11-12 03:36:00+00	\N	\N	2026-11-12 11:35:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	479
520	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-11	f	\N	3	t	\N	0	2026-11-11 03:32:00+00	\N	\N	2026-11-11 11:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	477
521	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-10	f	\N	3	t	\N	0	2026-11-10 03:30:00+00	\N	\N	2026-11-10 06:31:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Site wiring and panel checks	t	t	Routine daily work completed	181
522	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-07	f	\N	3	t	\N	97	2026-11-07 03:15:00+00	\N	\N	2026-11-07 12:52:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	577
523	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-04	f	\N	3	t	\N	9	2026-11-04 03:18:00+00	\N	\N	2026-11-04 11:27:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	489
524	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-03	f	\N	3	t	\N	66	2026-11-03 03:28:00+00	\N	\N	2026-11-03 12:34:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	546
525	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-02	f	\N	3	t	\N	71	2026-11-02 03:32:00+00	\N	\N	2026-11-02 12:43:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	551
526	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-11-01	f	\N	3	t	\N	49	2026-11-01 03:41:00+00	\N	\N	2026-11-01 12:30:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	529
527	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-31	f	\N	3	t	\N	52	2026-10-31 03:34:00+00	\N	\N	2026-10-31 12:26:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	532
528	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-30	f	\N	3	t	\N	29	2026-10-30 03:33:00+00	\N	\N	2026-10-30 12:02:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	509
529	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-29	f	\N	3	t	\N	25	2026-10-29 03:23:00+00	\N	\N	2026-10-29 11:48:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	505
530	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-28	f	\N	3	t	\N	36	2026-10-28 03:31:00+00	\N	\N	2026-10-28 12:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	516
531	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-27	f	\N	3	t	\N	21	2026-10-27 03:23:00+00	\N	\N	2026-10-27 11:44:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	501
532	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-26	f	\N	3	t	\N	77	2026-10-26 03:23:00+00	\N	\N	2026-10-26 12:40:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	557
533	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-24	f	\N	3	t	\N	34	2026-10-24 03:47:00+00	\N	\N	2026-10-24 12:21:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	514
534	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-23	f	\N	3	t	\N	97	2026-10-23 03:44:00+00	\N	\N	2026-10-23 13:21:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	577
535	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-22	f	\N	3	t	\N	4	2026-10-22 03:31:00+00	\N	\N	2026-10-22 11:35:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	484
536	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-21	f	\N	3	t	\N	57	2026-10-21 03:50:00+00	\N	\N	2026-10-21 12:47:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	537
537	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-20	f	\N	3	t	\N	0	2026-10-20 03:19:00+00	\N	\N	2026-10-20 06:50:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Motor maintenance and testing	t	t	Routine daily work completed	211
538	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-17	f	\N	3	t	\N	31	2026-10-17 03:37:00+00	\N	\N	2026-10-17 12:08:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	511
539	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-16	f	\N	3	f	\N	33	2026-10-16 03:52:00+00	\N	\N	2026-10-16 12:25:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	513
540	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-15	f	\N	3	f	\N	34	2026-10-15 03:52:00+00	\N	\N	2026-10-15 12:26:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	514
541	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-14	f	\N	3	f	\N	5	2026-10-14 03:51:00+00	\N	\N	2026-10-14 11:56:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	485
542	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-13	f	\N	3	t	\N	0	2026-10-13 03:26:00+00	\N	\N	2026-10-13 11:26:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	480
543	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-12	f	\N	3	t	\N	0	2026-10-12 03:17:00+00	\N	\N	2026-10-12 11:14:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	477
544	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-10	f	\N	3	t	\N	14	2026-10-10 03:31:00+00	\N	\N	2026-10-10 11:45:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	494
545	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-09	f	\N	3	t	\N	76	2026-10-09 03:22:00+00	\N	\N	2026-10-09 12:38:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	556
546	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-08	f	\N	3	t	\N	69	2026-10-08 03:20:00+00	\N	\N	2026-10-08 12:29:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	549
547	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-07	f	\N	3	t	\N	17	2026-10-07 03:25:00+00	\N	\N	2026-10-07 11:42:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	497
548	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-06	f	\N	3	f	\N	33	2026-10-06 03:54:00+00	\N	\N	2026-10-06 12:27:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	513
549	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-05	f	\N	3	f	\N	27	2026-10-05 03:52:00+00	\N	\N	2026-10-05 12:19:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	507
550	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-03	f	\N	3	t	\N	66	2026-10-03 03:20:00+00	\N	\N	2026-10-03 12:26:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	546
551	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-10-01	f	\N	3	t	\N	0	2026-10-01 03:47:00+00	\N	\N	2026-10-01 11:47:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	480
552	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-30	f	\N	3	t	\N	46	2026-09-30 03:39:00+00	\N	\N	2026-09-30 12:25:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	526
553	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-29	f	\N	3	f	\N	59	2026-09-29 03:54:00+00	\N	\N	2026-09-29 12:53:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	539
554	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-28	f	\N	3	t	\N	43	2026-09-28 03:24:00+00	\N	\N	2026-09-28 12:07:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	523
555	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-26	f	\N	3	t	\N	13	2026-09-26 03:17:00+00	\N	\N	2026-09-26 11:30:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	493
556	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-25	f	\N	3	t	\N	20	2026-09-25 03:30:00+00	\N	\N	2026-09-25 11:50:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	500
557	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-24	f	\N	3	t	\N	49	2026-09-24 03:44:00+00	\N	\N	2026-09-24 12:33:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	529
558	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-23	f	\N	3	t	\N	50	2026-09-23 03:44:00+00	\N	\N	2026-09-23 12:34:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	530
559	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-22	f	\N	3	t	\N	61	2026-09-22 03:30:00+00	\N	\N	2026-09-22 12:31:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	541
560	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-21	f	\N	3	t	\N	58	2026-09-21 03:27:00+00	\N	\N	2026-09-21 12:25:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	538
561	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-19	f	\N	3	t	\N	29	2026-09-19 03:28:00+00	\N	\N	2026-09-19 11:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	509
562	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-18	f	\N	3	f	\N	58	2026-09-18 03:53:00+00	\N	\N	2026-09-18 12:51:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	538
563	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-16	f	\N	3	t	\N	0	2026-09-16 03:39:00+00	\N	\N	2026-09-16 07:25:00+00	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	Cable laying and termination	t	t	Routine daily work completed	226
564	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-14	f	\N	3	t	\N	38	2026-09-14 03:40:00+00	\N	\N	2026-09-14 12:18:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	518
565	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-12	f	\N	3	t	\N	92	2026-09-12 03:34:00+00	\N	\N	2026-09-12 13:06:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	572
566	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-11	f	\N	3	t	\N	62	2026-09-11 03:16:00+00	\N	\N	2026-09-11 12:18:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	542
567	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-10	f	\N	3	t	\N	28	2026-09-10 03:21:00+00	\N	\N	2026-09-10 11:49:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	508
568	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-09	f	\N	3	t	\N	69	2026-09-09 03:32:00+00	\N	\N	2026-09-09 12:41:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	549
569	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-08	f	\N	3	t	\N	51	2026-09-08 03:17:00+00	\N	\N	2026-09-08 12:08:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	531
570	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-07	f	\N	3	t	\N	84	2026-09-07 03:33:00+00	\N	\N	2026-09-07 12:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	564
571	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-05	f	\N	3	t	\N	43	2026-09-05 03:43:00+00	\N	\N	2026-09-05 12:26:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	523
572	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-04	f	\N	3	t	\N	84	2026-09-04 03:33:00+00	\N	\N	2026-09-04 12:57:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	564
573	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-03	f	\N	3	f	\N	23	2026-09-03 03:53:00+00	\N	\N	2026-09-03 12:16:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	503
574	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-09-01	f	\N	3	t	\N	16	2026-09-01 03:48:00+00	\N	\N	2026-09-01 12:04:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	496
575	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-31	f	\N	3	t	\N	47	2026-08-31 03:39:00+00	\N	\N	2026-08-31 12:26:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	527
576	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-29	f	\N	3	t	\N	98	2026-08-29 03:30:00+00	\N	\N	2026-08-29 13:08:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Cable laying and termination	t	t	Routine daily work completed	578
577	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-28	f	\N	3	t	\N	12	2026-08-28 03:33:00+00	\N	\N	2026-08-28 11:45:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Site wiring and panel checks	t	t	Routine daily work completed	492
578	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-27	f	\N	3	t	\N	59	2026-08-27 03:40:00+00	\N	\N	2026-08-27 12:39:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	539
579	2026-11-25 17:15:17.063076+00	test-data	2026-11-25 17:15:17.063076+00	\N	2026-08-26	f	\N	3	t	\N	38	2026-08-26 03:43:00+00	\N	\N	2026-08-26 12:21:00+00	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	Motor maintenance and testing	t	t	Routine daily work completed	518
580	2026-09-01 03:28:00+00	testdata.seed	2026-09-01 12:12:00+00	testdata.seed	2026-09-01	f	\N	9	t	\N	44	2026-09-01 03:28:00+00	20.302948795522447	85.82408292498293	2026-09-01 12:12:00+00	20.302948795522447	85.82408292498293	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	524
581	2026-09-01 03:39:00+00	testdata.seed	2026-09-01 08:20:00+00	testdata.seed	2026-09-01	f	\N	10	t	\N	0	2026-09-01 03:39:00+00	20.293502575477458	85.81839173220807	2026-09-01 08:20:00+00	20.293502575477458	85.81839173220807	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	281
582	2026-09-01 03:23:00+00	testdata.seed	2026-09-01 12:10:00+00	testdata.seed	2026-09-01	f	\N	11	t	\N	47	2026-09-01 03:23:00+00	20.304429613955918	85.81634337258342	2026-09-01 12:10:00+00	20.304429613955918	85.81634337258342	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	527
583	2026-09-01 03:15:00+00	testdata.seed	2026-09-01 12:23:00+00	testdata.seed	2026-09-01	f	\N	12	t	\N	68	2026-09-01 03:15:00+00	20.301975412106334	85.81945675222886	2026-09-01 12:23:00+00	20.301975412106334	85.81945675222886	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	548
584	2026-09-01 03:39:00+00	testdata.seed	2026-09-01 12:54:00+00	testdata.seed	2026-09-01	f	\N	13	t	\N	75	2026-09-01 03:39:00+00	20.301253228288203	85.82164501264018	2026-09-01 12:54:00+00	20.301253228288203	85.82164501264018	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	555
585	2026-09-01 04:07:00+00	testdata.seed	2026-09-01 13:25:00+00	testdata.seed	2026-09-01	f	\N	15	t	\N	78	2026-09-01 04:07:00+00	20.300509452667463	85.81719729175356	2026-09-01 13:25:00+00	20.300509452667463	85.81719729175356	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	558
586	2026-09-01 03:21:00+00	testdata.seed	2026-09-01 12:27:00+00	testdata.seed	2026-09-01	f	\N	16	t	\N	66	2026-09-01 03:21:00+00	20.303619875868044	85.82459442780772	2026-09-01 12:27:00+00	20.303619875868044	85.82459442780772	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	546
587	2026-09-01 03:25:00+00	testdata.seed	2026-09-01 07:43:00+00	testdata.seed	2026-09-01	f	\N	17	t	\N	0	2026-09-01 03:25:00+00	20.301768759164574	85.83280032282859	2026-09-01 07:43:00+00	20.301768759164574	85.83280032282859	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	258
588	2026-09-02 03:57:00+00	testdata.seed	2026-09-02 12:36:00+00	testdata.seed	2026-09-02	f	\N	9	t	\N	39	2026-09-02 03:57:00+00	20.302259899852952	85.82490061843498	2026-09-02 12:36:00+00	20.302259899852952	85.82490061843498	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	519
589	2026-09-02 03:06:00+00	testdata.seed	2026-09-02 11:09:00+00	testdata.seed	2026-09-02	f	\N	10	t	\N	3	2026-09-02 03:06:00+00	20.293886959542	85.81596866665056	2026-09-02 11:09:00+00	20.293886959542	85.81596866665056	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	483
590	2026-09-02 03:50:00+00	testdata.seed	2026-09-02 13:39:00+00	testdata.seed	2026-09-02	f	\N	11	t	\N	109	2026-09-02 03:50:00+00	20.30149067476169	85.81501580474162	2026-09-02 13:39:00+00	20.30149067476169	85.81501580474162	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	589
591	2026-09-02 03:46:00+00	testdata.seed	2026-09-02 13:03:00+00	testdata.seed	2026-09-02	f	\N	12	t	\N	77	2026-09-02 03:46:00+00	20.29217343441995	85.82102085496693	2026-09-02 13:03:00+00	20.29217343441995	85.82102085496693	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	557
592	2026-09-02 04:04:00+00	testdata.seed	2026-09-02 13:07:00+00	testdata.seed	2026-09-02	f	\N	13	t	\N	63	2026-09-02 04:04:00+00	20.298472120589754	85.81791467204003	2026-09-02 13:07:00+00	20.298472120589754	85.81791467204003	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	543
593	2026-09-02 03:31:00+00	testdata.seed	2026-09-02 12:16:00+00	testdata.seed	2026-09-02	f	\N	14	t	\N	45	2026-09-02 03:31:00+00	20.298566861208737	85.82367634510967	2026-09-02 12:16:00+00	20.298566861208737	85.82367634510967	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	525
594	2026-09-02 03:13:00+00	testdata.seed	2026-09-02 12:13:00+00	testdata.seed	2026-09-02	f	\N	15	t	\N	60	2026-09-02 03:13:00+00	20.294083141397557	85.81840987867821	2026-09-02 12:13:00+00	20.294083141397557	85.81840987867821	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	540
595	2026-09-02 03:10:00+00	testdata.seed	2026-09-02 12:22:00+00	testdata.seed	2026-09-02	f	\N	16	t	\N	72	2026-09-02 03:10:00+00	20.296995328809462	85.83127960605147	2026-09-02 12:22:00+00	20.296995328809462	85.83127960605147	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	552
670	2026-09-12 03:58:00+00	testdata.seed	2026-09-12 08:41:00+00	testdata.seed	2026-09-12	f	\N	12	t	\N	0	2026-09-12 03:58:00+00	20.299722806458036	85.8256831489404	2026-09-12 08:41:00+00	20.299722806458036	85.8256831489404	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	283
596	2026-09-02 03:29:00+00	testdata.seed	2026-09-02 12:20:00+00	testdata.seed	2026-09-02	f	\N	17	t	\N	51	2026-09-02 03:29:00+00	20.30031890984157	85.83205633801526	2026-09-02 12:20:00+00	20.30031890984157	85.83205633801526	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	531
597	2026-09-03 03:32:00+00	testdata.seed	2026-09-03 13:02:00+00	testdata.seed	2026-09-03	f	\N	9	t	\N	90	2026-09-03 03:32:00+00	20.30375332721425	85.83239231389115	2026-09-03 13:02:00+00	20.30375332721425	85.83239231389115	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	570
598	2026-09-03 03:28:00+00	testdata.seed	2026-09-03 12:07:00+00	testdata.seed	2026-09-03	f	\N	10	t	\N	39	2026-09-03 03:28:00+00	20.29155613801857	85.82516021821112	2026-09-03 12:07:00+00	20.29155613801857	85.82516021821112	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	519
599	2026-09-03 03:54:00+00	testdata.seed	2026-09-03 12:23:00+00	testdata.seed	2026-09-03	f	\N	11	t	\N	29	2026-09-03 03:54:00+00	20.28984397566081	85.81799389899723	2026-09-03 12:23:00+00	20.28984397566081	85.81799389899723	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	509
600	2026-09-03 03:58:00+00	testdata.seed	2026-09-03 12:24:00+00	testdata.seed	2026-09-03	f	\N	12	t	\N	26	2026-09-03 03:58:00+00	20.2954540075685	85.82101578538408	2026-09-03 12:24:00+00	20.2954540075685	85.82101578538408	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	506
601	2026-09-03 03:20:00+00	testdata.seed	2026-09-03 12:17:00+00	testdata.seed	2026-09-03	f	\N	13	t	\N	57	2026-09-03 03:20:00+00	20.302032049382433	85.83043423996476	2026-09-03 12:17:00+00	20.302032049382433	85.83043423996476	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	537
602	2026-09-03 03:32:00+00	testdata.seed	2026-09-03 11:51:00+00	testdata.seed	2026-09-03	f	\N	14	t	\N	19	2026-09-03 03:32:00+00	20.286198116688976	85.81636239196041	2026-09-03 11:51:00+00	20.286198116688976	85.81636239196041	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	499
603	2026-09-03 03:47:00+00	testdata.seed	2026-09-03 12:29:00+00	testdata.seed	2026-09-03	f	\N	15	t	\N	42	2026-09-03 03:47:00+00	20.297001203123227	85.83117109189175	2026-09-03 12:29:00+00	20.297001203123227	85.83117109189175	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	522
604	2026-09-03 03:28:00+00	testdata.seed	2026-09-03 11:21:00+00	testdata.seed	2026-09-03	f	\N	16	t	\N	0	2026-09-03 03:28:00+00	20.293139003200313	85.81763518246288	2026-09-03 11:21:00+00	20.293139003200313	85.81763518246288	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	473
605	2026-09-03 03:32:00+00	testdata.seed	2026-09-03 11:36:00+00	testdata.seed	2026-09-03	f	\N	17	t	\N	4	2026-09-03 03:32:00+00	20.29851568844259	85.82010944550571	2026-09-03 11:36:00+00	20.29851568844259	85.82010944550571	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	484
606	2026-09-04 03:32:00+00	testdata.seed	2026-09-04 12:34:00+00	testdata.seed	2026-09-04	f	\N	9	t	\N	62	2026-09-04 03:32:00+00	20.291994002402248	85.81986201412533	2026-09-04 12:34:00+00	20.291994002402248	85.81986201412533	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	542
607	2026-09-04 03:17:00+00	testdata.seed	2026-09-04 12:47:00+00	testdata.seed	2026-09-04	f	\N	10	t	\N	90	2026-09-04 03:17:00+00	20.291374254396025	85.83359751347244	2026-09-04 12:47:00+00	20.291374254396025	85.83359751347244	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	570
608	2026-09-04 03:12:00+00	testdata.seed	2026-09-04 12:39:00+00	testdata.seed	2026-09-04	f	\N	11	t	\N	87	2026-09-04 03:12:00+00	20.293225067520492	85.83054634198331	2026-09-04 12:39:00+00	20.293225067520492	85.83054634198331	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	567
609	2026-09-04 03:18:00+00	testdata.seed	2026-09-04 12:12:00+00	testdata.seed	2026-09-04	f	\N	12	t	\N	54	2026-09-04 03:18:00+00	20.292371018129106	85.82626217121442	2026-09-04 12:12:00+00	20.292371018129106	85.82626217121442	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	534
610	2026-09-04 03:45:00+00	testdata.seed	2026-09-04 08:05:00+00	testdata.seed	2026-09-04	f	\N	13	t	\N	0	2026-09-04 03:45:00+00	20.291317165985124	85.81575758156387	2026-09-04 08:05:00+00	20.291317165985124	85.81575758156387	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	260
611	2026-09-04 03:37:00+00	testdata.seed	2026-09-04 12:20:00+00	testdata.seed	2026-09-04	f	\N	14	t	\N	43	2026-09-04 03:37:00+00	20.30540865511528	85.81564623220213	2026-09-04 12:20:00+00	20.30540865511528	85.81564623220213	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	523
612	2026-09-04 03:44:00+00	testdata.seed	2026-09-04 11:49:00+00	testdata.seed	2026-09-04	f	\N	15	t	\N	5	2026-09-04 03:44:00+00	20.28797740291444	85.82572356512792	2026-09-04 11:49:00+00	20.28797740291444	85.82572356512792	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	485
613	2026-09-04 03:49:00+00	testdata.seed	2026-09-04 12:19:00+00	testdata.seed	2026-09-04	f	\N	16	t	\N	30	2026-09-04 03:49:00+00	20.301695135458715	85.82664510122325	2026-09-04 12:19:00+00	20.301695135458715	85.82664510122325	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	510
614	2026-09-04 03:09:00+00	testdata.seed	2026-09-04 12:57:00+00	testdata.seed	2026-09-04	f	\N	17	t	\N	108	2026-09-04 03:09:00+00	20.294183811002384	85.82665571302408	2026-09-04 12:57:00+00	20.294183811002384	85.82665571302408	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	588
615	2026-09-05 03:59:00+00	testdata.seed	2026-09-05 13:15:00+00	testdata.seed	2026-09-05	f	\N	9	t	\N	76	2026-09-05 03:59:00+00	20.30366806405178	85.82822926926228	2026-09-05 13:15:00+00	20.30366806405178	85.82822926926228	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	556
616	2026-09-05 03:37:00+00	testdata.seed	2026-09-05 12:16:00+00	testdata.seed	2026-09-05	f	\N	10	t	\N	39	2026-09-05 03:37:00+00	20.29193762779043	85.83083631294315	2026-09-05 12:16:00+00	20.29193762779043	85.83083631294315	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	519
617	2026-09-05 03:08:00+00	testdata.seed	2026-09-05 11:34:00+00	testdata.seed	2026-09-05	f	\N	12	t	\N	26	2026-09-05 03:08:00+00	20.300006012524744	85.820291113932	2026-09-05 11:34:00+00	20.300006012524744	85.820291113932	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	506
618	2026-09-05 03:20:00+00	testdata.seed	2026-09-05 11:48:00+00	testdata.seed	2026-09-05	f	\N	13	t	\N	28	2026-09-05 03:20:00+00	20.301457868286466	85.8208776504376	2026-09-05 11:48:00+00	20.301457868286466	85.8208776504376	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	508
619	2026-09-05 03:48:00+00	testdata.seed	2026-09-05 12:03:00+00	testdata.seed	2026-09-05	f	\N	14	t	\N	15	2026-09-05 03:48:00+00	20.297317256792805	85.82893356454329	2026-09-05 12:03:00+00	20.297317256792805	85.82893356454329	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	495
620	2026-09-05 03:20:00+00	testdata.seed	2026-09-05 07:37:00+00	testdata.seed	2026-09-05	f	\N	15	t	\N	0	2026-09-05 03:20:00+00	20.28684637459601	85.82495167779237	2026-09-05 07:37:00+00	20.28684637459601	85.82495167779237	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	257
621	2026-09-05 03:43:00+00	testdata.seed	2026-09-05 11:36:00+00	testdata.seed	2026-09-05	f	\N	16	t	\N	0	2026-09-05 03:43:00+00	20.29459540167721	85.81702595623672	2026-09-05 11:36:00+00	20.29459540167721	85.81702595623672	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	473
622	2026-09-05 03:53:00+00	testdata.seed	2026-09-05 12:13:00+00	testdata.seed	2026-09-05	f	\N	17	t	\N	20	2026-09-05 03:53:00+00	20.30163198820665	85.8277518606215	2026-09-05 12:13:00+00	20.30163198820665	85.8277518606215	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	500
623	2026-09-07 03:28:00+00	testdata.seed	2026-09-07 12:27:00+00	testdata.seed	2026-09-07	f	\N	9	t	\N	59	2026-09-07 03:28:00+00	20.286668342456455	85.8288453352056	2026-09-07 12:27:00+00	20.286668342456455	85.8288453352056	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	539
624	2026-09-07 03:55:00+00	testdata.seed	2026-09-07 13:38:00+00	testdata.seed	2026-09-07	f	\N	10	t	\N	103	2026-09-07 03:55:00+00	20.291199486229807	85.81745366752568	2026-09-07 13:38:00+00	20.291199486229807	85.81745366752568	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	583
625	2026-09-07 04:06:00+00	testdata.seed	2026-09-07 12:49:00+00	testdata.seed	2026-09-07	f	\N	12	t	\N	43	2026-09-07 04:06:00+00	20.29137632235862	85.82079489379207	2026-09-07 12:49:00+00	20.29137632235862	85.82079489379207	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	523
626	2026-09-07 03:16:00+00	testdata.seed	2026-09-07 12:53:00+00	testdata.seed	2026-09-07	f	\N	13	t	\N	97	2026-09-07 03:16:00+00	20.28968604484096	85.81526017627868	2026-09-07 12:53:00+00	20.28968604484096	85.81526017627868	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	577
627	2026-09-07 04:10:00+00	testdata.seed	2026-09-07 13:44:00+00	testdata.seed	2026-09-07	f	\N	14	t	\N	94	2026-09-07 04:10:00+00	20.29140445580791	85.82716013108498	2026-09-07 13:44:00+00	20.29140445580791	85.82716013108498	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	574
628	2026-09-07 03:45:00+00	testdata.seed	2026-09-07 11:42:00+00	testdata.seed	2026-09-07	f	\N	15	t	\N	0	2026-09-07 03:45:00+00	20.29925735442052	85.81472818664132	2026-09-07 11:42:00+00	20.29925735442052	85.81472818664132	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	477
629	2026-09-07 04:05:00+00	testdata.seed	2026-09-07 12:02:00+00	testdata.seed	2026-09-07	f	\N	16	t	\N	0	2026-09-07 04:05:00+00	20.305503872373972	85.82808286388347	2026-09-07 12:02:00+00	20.305503872373972	85.82808286388347	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	477
630	2026-09-07 03:56:00+00	testdata.seed	2026-09-07 13:16:00+00	testdata.seed	2026-09-07	f	\N	17	t	\N	80	2026-09-07 03:56:00+00	20.30562342351674	85.83351999813172	2026-09-07 13:16:00+00	20.30562342351674	85.83351999813172	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	560
631	2026-09-08 03:40:00+00	testdata.seed	2026-09-08 12:13:00+00	testdata.seed	2026-09-08	f	\N	9	t	\N	33	2026-09-08 03:40:00+00	20.303324260747576	85.82199453043329	2026-09-08 12:13:00+00	20.303324260747576	85.82199453043329	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	513
632	2026-09-08 04:03:00+00	testdata.seed	2026-09-08 13:03:00+00	testdata.seed	2026-09-08	f	\N	10	t	\N	60	2026-09-08 04:03:00+00	20.30232875026972	85.83244044551084	2026-09-08 13:03:00+00	20.30232875026972	85.83244044551084	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	540
633	2026-09-08 03:44:00+00	testdata.seed	2026-09-08 11:58:00+00	testdata.seed	2026-09-08	f	\N	11	t	\N	14	2026-09-08 03:44:00+00	20.28926588455856	85.82271076440122	2026-09-08 11:58:00+00	20.28926588455856	85.82271076440122	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	494
634	2026-09-08 03:05:00+00	testdata.seed	2026-09-08 11:40:00+00	testdata.seed	2026-09-08	f	\N	12	t	\N	35	2026-09-08 03:05:00+00	20.30237508162789	85.83120120112945	2026-09-08 11:40:00+00	20.30237508162789	85.83120120112945	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	515
635	2026-09-08 03:09:00+00	testdata.seed	2026-09-08 12:20:00+00	testdata.seed	2026-09-08	f	\N	13	t	\N	71	2026-09-08 03:09:00+00	20.289551455248027	85.82048072415185	2026-09-08 12:20:00+00	20.289551455248027	85.82048072415185	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	551
636	2026-09-08 03:38:00+00	testdata.seed	2026-09-08 11:45:00+00	testdata.seed	2026-09-08	f	\N	14	t	\N	7	2026-09-08 03:38:00+00	20.300394342806865	85.81651503097993	2026-09-08 11:45:00+00	20.300394342806865	85.81651503097993	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	487
637	2026-09-08 03:32:00+00	testdata.seed	2026-09-08 13:10:00+00	testdata.seed	2026-09-08	f	\N	15	t	\N	98	2026-09-08 03:32:00+00	20.30307423423761	85.82614776538412	2026-09-08 13:10:00+00	20.30307423423761	85.82614776538412	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	578
638	2026-09-08 03:55:00+00	testdata.seed	2026-09-08 12:33:00+00	testdata.seed	2026-09-08	f	\N	16	t	\N	38	2026-09-08 03:55:00+00	20.296879619211428	85.83392175679157	2026-09-08 12:33:00+00	20.296879619211428	85.83392175679157	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	518
639	2026-09-08 03:25:00+00	testdata.seed	2026-09-08 12:20:00+00	testdata.seed	2026-09-08	f	\N	17	t	\N	55	2026-09-08 03:25:00+00	20.28819842921578	85.81733784668633	2026-09-08 12:20:00+00	20.28819842921578	85.81733784668633	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	535
640	2026-09-09 03:38:00+00	testdata.seed	2026-09-09 12:07:00+00	testdata.seed	2026-09-09	f	\N	9	t	\N	29	2026-09-09 03:38:00+00	20.28693177190085	85.82635443783734	2026-09-09 12:07:00+00	20.28693177190085	85.82635443783734	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	509
641	2026-09-09 03:25:00+00	testdata.seed	2026-09-09 13:10:00+00	testdata.seed	2026-09-09	f	\N	10	t	\N	105	2026-09-09 03:25:00+00	20.291958261331214	85.82532330633485	2026-09-09 13:10:00+00	20.291958261331214	85.82532330633485	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	585
642	2026-09-09 03:54:00+00	testdata.seed	2026-09-09 12:08:00+00	testdata.seed	2026-09-09	f	\N	11	t	\N	14	2026-09-09 03:54:00+00	20.305622371105404	85.82709635016462	2026-09-09 12:08:00+00	20.305622371105404	85.82709635016462	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	494
643	2026-09-09 04:06:00+00	testdata.seed	2026-09-09 13:56:00+00	testdata.seed	2026-09-09	f	\N	12	t	\N	110	2026-09-09 04:06:00+00	20.294553058057375	85.8307425663728	2026-09-09 13:56:00+00	20.294553058057375	85.8307425663728	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	590
644	2026-09-09 03:26:00+00	testdata.seed	2026-09-09 12:48:00+00	testdata.seed	2026-09-09	f	\N	13	t	\N	82	2026-09-09 03:26:00+00	20.296423807601556	85.81809246213953	2026-09-09 12:48:00+00	20.296423807601556	85.81809246213953	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	562
645	2026-09-09 03:25:00+00	testdata.seed	2026-09-09 11:18:00+00	testdata.seed	2026-09-09	f	\N	14	t	\N	0	2026-09-09 03:25:00+00	20.30384384887765	85.82479984409626	2026-09-09 11:18:00+00	20.30384384887765	85.82479984409626	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	473
646	2026-09-09 03:05:00+00	testdata.seed	2026-09-09 12:42:00+00	testdata.seed	2026-09-09	f	\N	15	t	\N	97	2026-09-09 03:05:00+00	20.293591147676647	85.82185993062	2026-09-09 12:42:00+00	20.293591147676647	85.82185993062	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	577
647	2026-09-09 03:24:00+00	testdata.seed	2026-09-09 12:30:00+00	testdata.seed	2026-09-09	f	\N	16	t	\N	66	2026-09-09 03:24:00+00	20.29830037195804	85.81703048928175	2026-09-09 12:30:00+00	20.29830037195804	85.81703048928175	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	546
648	2026-09-09 04:07:00+00	testdata.seed	2026-09-09 12:10:00+00	testdata.seed	2026-09-09	f	\N	17	t	\N	3	2026-09-09 04:07:00+00	20.30357954753595	85.829032483231	2026-09-09 12:10:00+00	20.30357954753595	85.829032483231	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	483
649	2026-09-10 03:43:00+00	testdata.seed	2026-09-10 12:55:00+00	testdata.seed	2026-09-10	f	\N	9	t	\N	72	2026-09-10 03:43:00+00	20.28845097949919	85.82398761983357	2026-09-10 12:55:00+00	20.28845097949919	85.82398761983357	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	552
650	2026-09-10 03:36:00+00	testdata.seed	2026-09-10 13:12:00+00	testdata.seed	2026-09-10	f	\N	10	t	\N	96	2026-09-10 03:36:00+00	20.29327354739957	85.83080560941337	2026-09-10 13:12:00+00	20.29327354739957	85.83080560941337	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	576
651	2026-09-10 03:49:00+00	testdata.seed	2026-09-10 11:49:00+00	testdata.seed	2026-09-10	f	\N	11	t	\N	0	2026-09-10 03:49:00+00	20.287480697157836	85.8340090830457	2026-09-10 11:49:00+00	20.287480697157836	85.8340090830457	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	480
652	2026-09-10 03:44:00+00	testdata.seed	2026-09-10 12:07:00+00	testdata.seed	2026-09-10	f	\N	12	t	\N	23	2026-09-10 03:44:00+00	20.30116584505172	85.81902095838909	2026-09-10 12:07:00+00	20.30116584505172	85.81902095838909	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	503
653	2026-09-10 04:09:00+00	testdata.seed	2026-09-10 13:10:00+00	testdata.seed	2026-09-10	f	\N	13	t	\N	61	2026-09-10 04:09:00+00	20.292734252715512	85.83264211128623	2026-09-10 13:10:00+00	20.292734252715512	85.83264211128623	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	541
654	2026-09-10 04:08:00+00	testdata.seed	2026-09-10 12:49:00+00	testdata.seed	2026-09-10	f	\N	14	t	\N	41	2026-09-10 04:08:00+00	20.29237364816915	85.8184297137866	2026-09-10 12:49:00+00	20.29237364816915	85.8184297137866	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	521
655	2026-09-10 03:49:00+00	testdata.seed	2026-09-10 13:16:00+00	testdata.seed	2026-09-10	f	\N	15	t	\N	87	2026-09-10 03:49:00+00	20.30184367975445	85.8226939983117	2026-09-10 13:16:00+00	20.30184367975445	85.8226939983117	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	567
656	2026-09-10 03:53:00+00	testdata.seed	2026-09-10 12:10:00+00	testdata.seed	2026-09-10	f	\N	16	t	\N	17	2026-09-10 03:53:00+00	20.289187570882092	85.8293605875025	2026-09-10 12:10:00+00	20.289187570882092	85.8293605875025	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	497
657	2026-09-10 03:21:00+00	testdata.seed	2026-09-10 12:06:00+00	testdata.seed	2026-09-10	f	\N	17	t	\N	45	2026-09-10 03:21:00+00	20.291452580000307	85.83121292157738	2026-09-10 12:06:00+00	20.291452580000307	85.83121292157738	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	525
658	2026-09-11 04:01:00+00	testdata.seed	2026-09-11 12:24:00+00	testdata.seed	2026-09-11	f	\N	9	t	\N	23	2026-09-11 04:01:00+00	20.289007245985434	85.82703753621402	2026-09-11 12:24:00+00	20.289007245985434	85.82703753621402	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	503
659	2026-09-11 03:23:00+00	testdata.seed	2026-09-11 12:24:00+00	testdata.seed	2026-09-11	f	\N	10	t	\N	61	2026-09-11 03:23:00+00	20.301548442417864	85.819858200415	2026-09-11 12:24:00+00	20.301548442417864	85.819858200415	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	541
660	2026-09-11 03:56:00+00	testdata.seed	2026-09-11 12:37:00+00	testdata.seed	2026-09-11	f	\N	11	t	\N	41	2026-09-11 03:56:00+00	20.2865344161674	85.82882924573558	2026-09-11 12:37:00+00	20.2865344161674	85.82882924573558	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	521
661	2026-09-11 03:48:00+00	testdata.seed	2026-09-11 11:50:00+00	testdata.seed	2026-09-11	f	\N	12	t	\N	2	2026-09-11 03:48:00+00	20.299683499009483	85.83295788173298	2026-09-11 11:50:00+00	20.299683499009483	85.83295788173298	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	482
662	2026-09-11 03:31:00+00	testdata.seed	2026-09-11 12:15:00+00	testdata.seed	2026-09-11	f	\N	13	t	\N	44	2026-09-11 03:31:00+00	20.293143208874497	85.82110890937746	2026-09-11 12:15:00+00	20.293143208874497	85.82110890937746	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	524
663	2026-09-11 03:27:00+00	testdata.seed	2026-09-11 11:18:00+00	testdata.seed	2026-09-11	f	\N	14	t	\N	0	2026-09-11 03:27:00+00	20.291441097199755	85.82853383914414	2026-09-11 11:18:00+00	20.291441097199755	85.82853383914414	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	471
664	2026-09-11 03:58:00+00	testdata.seed	2026-09-11 13:34:00+00	testdata.seed	2026-09-11	f	\N	15	t	\N	96	2026-09-11 03:58:00+00	20.30166402605803	85.824018855639	2026-09-11 13:34:00+00	20.30166402605803	85.824018855639	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	576
665	2026-09-11 03:48:00+00	testdata.seed	2026-09-11 11:39:00+00	testdata.seed	2026-09-11	f	\N	16	t	\N	0	2026-09-11 03:48:00+00	20.286849911480733	85.81889742217008	2026-09-11 11:39:00+00	20.286849911480733	85.81889742217008	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	471
666	2026-09-11 03:39:00+00	testdata.seed	2026-09-11 12:10:00+00	testdata.seed	2026-09-11	f	\N	17	t	\N	31	2026-09-11 03:39:00+00	20.286455761316383	85.81868448445063	2026-09-11 12:10:00+00	20.286455761316383	85.81868448445063	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	511
667	2026-09-12 03:40:00+00	testdata.seed	2026-09-12 12:49:00+00	testdata.seed	2026-09-12	f	\N	9	t	\N	69	2026-09-12 03:40:00+00	20.29870339712641	85.81607975920376	2026-09-12 12:49:00+00	20.29870339712641	85.81607975920376	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	549
668	2026-09-12 03:06:00+00	testdata.seed	2026-09-12 11:08:00+00	testdata.seed	2026-09-12	f	\N	10	t	\N	2	2026-09-12 03:06:00+00	20.28921654051095	85.83394626304796	2026-09-12 11:08:00+00	20.28921654051095	85.83394626304796	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	482
669	2026-09-12 03:31:00+00	testdata.seed	2026-09-12 12:38:00+00	testdata.seed	2026-09-12	f	\N	11	t	\N	67	2026-09-12 03:31:00+00	20.299562858523544	85.82861031772337	2026-09-12 12:38:00+00	20.299562858523544	85.82861031772337	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	547
671	2026-09-12 03:39:00+00	testdata.seed	2026-09-12 08:15:00+00	testdata.seed	2026-09-12	f	\N	13	t	\N	0	2026-09-12 03:39:00+00	20.286989581469484	85.82550464697692	2026-09-12 08:15:00+00	20.286989581469484	85.82550464697692	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	276
672	2026-09-12 03:34:00+00	testdata.seed	2026-09-12 13:24:00+00	testdata.seed	2026-09-12	f	\N	14	t	\N	110	2026-09-12 03:34:00+00	20.3043092199431	85.82765770084606	2026-09-12 13:24:00+00	20.3043092199431	85.82765770084606	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	590
673	2026-09-12 03:49:00+00	testdata.seed	2026-09-12 12:19:00+00	testdata.seed	2026-09-12	f	\N	15	t	\N	30	2026-09-12 03:49:00+00	20.29823212616439	85.81960699175124	2026-09-12 12:19:00+00	20.29823212616439	85.81960699175124	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	510
674	2026-09-12 03:37:00+00	testdata.seed	2026-09-12 11:31:00+00	testdata.seed	2026-09-12	f	\N	16	t	\N	0	2026-09-12 03:37:00+00	20.29897194736153	85.81716468614664	2026-09-12 11:31:00+00	20.29897194736153	85.81716468614664	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	474
675	2026-09-12 03:51:00+00	testdata.seed	2026-09-12 12:13:00+00	testdata.seed	2026-09-12	f	\N	17	t	\N	22	2026-09-12 03:51:00+00	20.302830345004047	85.82382234022002	2026-09-12 12:13:00+00	20.302830345004047	85.82382234022002	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	502
676	2026-09-14 04:10:00+00	testdata.seed	2026-09-14 13:47:00+00	testdata.seed	2026-09-14	f	\N	9	t	\N	97	2026-09-14 04:10:00+00	20.300742916828383	85.82058135152135	2026-09-14 13:47:00+00	20.300742916828383	85.82058135152135	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	577
677	2026-09-14 03:57:00+00	testdata.seed	2026-09-14 13:37:00+00	testdata.seed	2026-09-14	f	\N	10	t	\N	100	2026-09-14 03:57:00+00	20.287391085887833	85.82894127748094	2026-09-14 13:37:00+00	20.287391085887833	85.82894127748094	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	580
678	2026-09-14 03:43:00+00	testdata.seed	2026-09-14 12:34:00+00	testdata.seed	2026-09-14	f	\N	11	t	\N	51	2026-09-14 03:43:00+00	20.298428200949836	85.8315609954759	2026-09-14 12:34:00+00	20.298428200949836	85.8315609954759	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	531
679	2026-09-14 03:46:00+00	testdata.seed	2026-09-14 12:38:00+00	testdata.seed	2026-09-14	f	\N	12	t	\N	52	2026-09-14 03:46:00+00	20.29245871047684	85.82129218521119	2026-09-14 12:38:00+00	20.29245871047684	85.82129218521119	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	532
680	2026-09-14 03:27:00+00	testdata.seed	2026-09-14 12:54:00+00	testdata.seed	2026-09-14	f	\N	13	t	\N	87	2026-09-14 03:27:00+00	20.291249802709213	85.83344945561298	2026-09-14 12:54:00+00	20.291249802709213	85.83344945561298	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	567
681	2026-09-14 03:54:00+00	testdata.seed	2026-09-14 13:04:00+00	testdata.seed	2026-09-14	f	\N	14	t	\N	70	2026-09-14 03:54:00+00	20.288227284992562	85.82668710049683	2026-09-14 13:04:00+00	20.288227284992562	85.82668710049683	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	550
682	2026-09-14 04:04:00+00	testdata.seed	2026-09-14 12:24:00+00	testdata.seed	2026-09-14	f	\N	15	t	\N	20	2026-09-14 04:04:00+00	20.29029340289071	85.82466068605416	2026-09-14 12:24:00+00	20.29029340289071	85.82466068605416	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	500
683	2026-09-14 04:10:00+00	testdata.seed	2026-09-14 12:27:00+00	testdata.seed	2026-09-14	f	\N	16	t	\N	17	2026-09-14 04:10:00+00	20.301933629200057	85.81991365739343	2026-09-14 12:27:00+00	20.301933629200057	85.81991365739343	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	497
684	2026-09-15 04:07:00+00	testdata.seed	2026-09-15 12:14:00+00	testdata.seed	2026-09-15	f	\N	9	t	\N	7	2026-09-15 04:07:00+00	20.297277748393785	85.83131168449772	2026-09-15 12:14:00+00	20.297277748393785	85.83131168449772	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	487
685	2026-09-15 03:55:00+00	testdata.seed	2026-09-15 12:53:00+00	testdata.seed	2026-09-15	f	\N	10	t	\N	58	2026-09-15 03:55:00+00	20.29840473350378	85.82528187498288	2026-09-15 12:53:00+00	20.29840473350378	85.82528187498288	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	538
686	2026-09-15 03:24:00+00	testdata.seed	2026-09-15 12:47:00+00	testdata.seed	2026-09-15	f	\N	11	t	\N	83	2026-09-15 03:24:00+00	20.288979561056383	85.83044630775092	2026-09-15 12:47:00+00	20.288979561056383	85.83044630775092	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	563
687	2026-09-15 03:12:00+00	testdata.seed	2026-09-15 12:44:00+00	testdata.seed	2026-09-15	f	\N	12	t	\N	92	2026-09-15 03:12:00+00	20.29943287237069	85.81519047723418	2026-09-15 12:44:00+00	20.29943287237069	85.81519047723418	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	572
688	2026-09-15 03:27:00+00	testdata.seed	2026-09-15 11:34:00+00	testdata.seed	2026-09-15	f	\N	13	t	\N	7	2026-09-15 03:27:00+00	20.291451170891985	85.82530638404086	2026-09-15 11:34:00+00	20.291451170891985	85.82530638404086	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	487
689	2026-09-15 04:03:00+00	testdata.seed	2026-09-15 12:14:00+00	testdata.seed	2026-09-15	f	\N	14	t	\N	11	2026-09-15 04:03:00+00	20.28983144130304	85.81557285570373	2026-09-15 12:14:00+00	20.28983144130304	85.81557285570373	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	491
690	2026-09-15 03:24:00+00	testdata.seed	2026-09-15 12:06:00+00	testdata.seed	2026-09-15	f	\N	15	t	\N	42	2026-09-15 03:24:00+00	20.2989245023821	85.82429484601504	2026-09-15 12:06:00+00	20.2989245023821	85.82429484601504	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	522
691	2026-09-15 03:08:00+00	testdata.seed	2026-09-15 11:36:00+00	testdata.seed	2026-09-15	f	\N	16	t	\N	28	2026-09-15 03:08:00+00	20.290518730961466	85.82178313578487	2026-09-15 11:36:00+00	20.290518730961466	85.82178313578487	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	508
692	2026-09-15 04:04:00+00	testdata.seed	2026-09-15 13:21:00+00	testdata.seed	2026-09-15	f	\N	17	t	\N	77	2026-09-15 04:04:00+00	20.301042945451556	85.81760035867991	2026-09-15 13:21:00+00	20.301042945451556	85.81760035867991	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	557
693	2026-09-15 04:10:00+00	testdata.seed	2026-09-15 12:05:00+00	testdata.seed	2026-09-15	f	\N	18	t	\N	0	2026-09-15 04:10:00+00	20.295516746051245	85.81566338403444	2026-09-15 12:05:00+00	20.295516746051245	85.81566338403444	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	475
694	2026-09-16 03:37:00+00	testdata.seed	2026-09-16 12:09:00+00	testdata.seed	2026-09-16	f	\N	9	t	\N	32	2026-09-16 03:37:00+00	20.301235142658363	85.8177762082671	2026-09-16 12:09:00+00	20.301235142658363	85.8177762082671	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	512
695	2026-09-16 03:16:00+00	testdata.seed	2026-09-16 12:00:00+00	testdata.seed	2026-09-16	f	\N	10	t	\N	44	2026-09-16 03:16:00+00	20.299367984156778	85.81848871359722	2026-09-16 12:00:00+00	20.299367984156778	85.81848871359722	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	524
696	2026-09-16 03:35:00+00	testdata.seed	2026-09-16 11:53:00+00	testdata.seed	2026-09-16	f	\N	11	t	\N	18	2026-09-16 03:35:00+00	20.2993324524176	85.82439115569186	2026-09-16 11:53:00+00	20.2993324524176	85.82439115569186	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	498
697	2026-09-16 03:59:00+00	testdata.seed	2026-09-16 13:21:00+00	testdata.seed	2026-09-16	f	\N	12	t	\N	82	2026-09-16 03:59:00+00	20.294563550427466	85.83162335547256	2026-09-16 13:21:00+00	20.294563550427466	85.83162335547256	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	562
698	2026-09-16 03:44:00+00	testdata.seed	2026-09-16 12:54:00+00	testdata.seed	2026-09-16	f	\N	13	t	\N	70	2026-09-16 03:44:00+00	20.300868176442457	85.83320244427739	2026-09-16 12:54:00+00	20.300868176442457	85.83320244427739	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	550
699	2026-09-16 04:06:00+00	testdata.seed	2026-09-16 12:07:00+00	testdata.seed	2026-09-16	f	\N	14	t	\N	1	2026-09-16 04:06:00+00	20.30367419867768	85.81872107007192	2026-09-16 12:07:00+00	20.30367419867768	85.81872107007192	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	481
700	2026-09-16 03:15:00+00	testdata.seed	2026-09-16 11:50:00+00	testdata.seed	2026-09-16	f	\N	15	t	\N	35	2026-09-16 03:15:00+00	20.300396129000042	85.82694370604871	2026-09-16 11:50:00+00	20.300396129000042	85.82694370604871	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	515
701	2026-09-16 03:27:00+00	testdata.seed	2026-09-16 11:43:00+00	testdata.seed	2026-09-16	f	\N	16	t	\N	16	2026-09-16 03:27:00+00	20.298922106694217	85.81828598524622	2026-09-16 11:43:00+00	20.298922106694217	85.81828598524622	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	496
702	2026-09-16 03:59:00+00	testdata.seed	2026-09-16 11:52:00+00	testdata.seed	2026-09-16	f	\N	17	t	\N	0	2026-09-16 03:59:00+00	20.297038068773	85.81739763594392	2026-09-16 11:52:00+00	20.297038068773	85.81739763594392	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	473
703	2026-09-16 03:39:00+00	testdata.seed	2026-09-16 12:05:00+00	testdata.seed	2026-09-16	f	\N	18	t	\N	26	2026-09-16 03:39:00+00	20.30088265469748	85.82246603649996	2026-09-16 12:05:00+00	20.30088265469748	85.82246603649996	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	506
704	2026-09-17 04:03:00+00	testdata.seed	2026-09-17 13:46:00+00	testdata.seed	2026-09-17	f	\N	9	t	\N	103	2026-09-17 04:03:00+00	20.291561720502447	85.82158366028789	2026-09-17 13:46:00+00	20.291561720502447	85.82158366028789	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	583
705	2026-09-17 03:18:00+00	testdata.seed	2026-09-17 12:49:00+00	testdata.seed	2026-09-17	f	\N	10	t	\N	91	2026-09-17 03:18:00+00	20.288979843944258	85.81895182844545	2026-09-17 12:49:00+00	20.288979843944258	85.81895182844545	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	571
706	2026-09-17 03:53:00+00	testdata.seed	2026-09-17 13:00:00+00	testdata.seed	2026-09-17	f	\N	11	t	\N	67	2026-09-17 03:53:00+00	20.298760851566946	85.8154647029535	2026-09-17 13:00:00+00	20.298760851566946	85.8154647029535	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	547
707	2026-09-17 03:46:00+00	testdata.seed	2026-09-17 13:12:00+00	testdata.seed	2026-09-17	f	\N	12	t	\N	86	2026-09-17 03:46:00+00	20.29119713202228	85.82814058316929	2026-09-17 13:12:00+00	20.29119713202228	85.82814058316929	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	566
708	2026-09-17 03:49:00+00	testdata.seed	2026-09-17 12:48:00+00	testdata.seed	2026-09-17	f	\N	13	t	\N	59	2026-09-17 03:49:00+00	20.302619053548046	85.82500794479563	2026-09-17 12:48:00+00	20.302619053548046	85.82500794479563	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	539
709	2026-09-17 03:17:00+00	testdata.seed	2026-09-17 12:51:00+00	testdata.seed	2026-09-17	f	\N	14	t	\N	94	2026-09-17 03:17:00+00	20.291622322698945	85.8152446050764	2026-09-17 12:51:00+00	20.291622322698945	85.8152446050764	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	574
710	2026-09-17 03:13:00+00	testdata.seed	2026-09-17 12:10:00+00	testdata.seed	2026-09-17	f	\N	15	t	\N	57	2026-09-17 03:13:00+00	20.304551228209203	85.82578755884003	2026-09-17 12:10:00+00	20.304551228209203	85.82578755884003	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	537
711	2026-09-17 04:03:00+00	testdata.seed	2026-09-17 13:11:00+00	testdata.seed	2026-09-17	f	\N	16	t	\N	68	2026-09-17 04:03:00+00	20.2956726124258	85.81493932693498	2026-09-17 13:11:00+00	20.2956726124258	85.81493932693498	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	548
712	2026-09-17 03:22:00+00	testdata.seed	2026-09-17 11:15:00+00	testdata.seed	2026-09-17	f	\N	17	t	\N	0	2026-09-17 03:22:00+00	20.288203062628483	85.81633717402342	2026-09-17 11:15:00+00	20.288203062628483	85.81633717402342	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	473
713	2026-09-17 03:37:00+00	testdata.seed	2026-09-17 11:29:00+00	testdata.seed	2026-09-17	f	\N	18	t	\N	0	2026-09-17 03:37:00+00	20.30553736628386	85.82947861459415	2026-09-17 11:29:00+00	20.30553736628386	85.82947861459415	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	472
714	2026-09-18 03:20:00+00	testdata.seed	2026-09-18 07:51:00+00	testdata.seed	2026-09-18	f	\N	9	t	\N	0	2026-09-18 03:20:00+00	20.300444733678287	85.82064065393183	2026-09-18 07:51:00+00	20.300444733678287	85.82064065393183	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	271
715	2026-09-18 03:46:00+00	testdata.seed	2026-09-18 13:07:00+00	testdata.seed	2026-09-18	f	\N	10	t	\N	81	2026-09-18 03:46:00+00	20.304033035860755	85.82830909968057	2026-09-18 13:07:00+00	20.304033035860755	85.82830909968057	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	561
716	2026-09-18 04:10:00+00	testdata.seed	2026-09-18 13:50:00+00	testdata.seed	2026-09-18	f	\N	11	t	\N	100	2026-09-18 04:10:00+00	20.30306871240625	85.82287734327335	2026-09-18 13:50:00+00	20.30306871240625	85.82287734327335	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	580
717	2026-09-18 03:28:00+00	testdata.seed	2026-09-18 12:14:00+00	testdata.seed	2026-09-18	f	\N	12	t	\N	46	2026-09-18 03:28:00+00	20.289872063965912	85.8167743439061	2026-09-18 12:14:00+00	20.289872063965912	85.8167743439061	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	526
718	2026-09-18 03:53:00+00	testdata.seed	2026-09-18 12:44:00+00	testdata.seed	2026-09-18	f	\N	13	t	\N	51	2026-09-18 03:53:00+00	20.296698280432274	85.82447909962318	2026-09-18 12:44:00+00	20.296698280432274	85.82447909962318	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	531
719	2026-09-18 03:09:00+00	testdata.seed	2026-09-18 12:06:00+00	testdata.seed	2026-09-18	f	\N	14	t	\N	57	2026-09-18 03:09:00+00	20.29540842441091	85.81730576144079	2026-09-18 12:06:00+00	20.29540842441091	85.81730576144079	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	537
720	2026-09-18 03:45:00+00	testdata.seed	2026-09-18 12:09:00+00	testdata.seed	2026-09-18	f	\N	15	t	\N	24	2026-09-18 03:45:00+00	20.301439719717457	85.83177265234816	2026-09-18 12:09:00+00	20.301439719717457	85.83177265234816	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	504
721	2026-09-18 03:50:00+00	testdata.seed	2026-09-18 12:57:00+00	testdata.seed	2026-09-18	f	\N	16	t	\N	67	2026-09-18 03:50:00+00	20.303490344667434	85.81782720502514	2026-09-18 12:57:00+00	20.303490344667434	85.81782720502514	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	547
722	2026-09-18 03:52:00+00	testdata.seed	2026-09-18 13:25:00+00	testdata.seed	2026-09-18	f	\N	17	t	\N	93	2026-09-18 03:52:00+00	20.290436039958383	85.81601961573283	2026-09-18 13:25:00+00	20.290436039958383	85.81601961573283	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	573
723	2026-09-18 03:56:00+00	testdata.seed	2026-09-18 13:29:00+00	testdata.seed	2026-09-18	f	\N	18	t	\N	93	2026-09-18 03:56:00+00	20.288321181959173	85.81661316552835	2026-09-18 13:29:00+00	20.288321181959173	85.81661316552835	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	573
724	2026-09-19 03:56:00+00	testdata.seed	2026-09-19 11:46:00+00	testdata.seed	2026-09-19	f	\N	9	t	\N	0	2026-09-19 03:56:00+00	20.29098631430218	85.81552225739698	2026-09-19 11:46:00+00	20.29098631430218	85.81552225739698	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	470
725	2026-09-19 03:26:00+00	testdata.seed	2026-09-19 12:23:00+00	testdata.seed	2026-09-19	f	\N	10	t	\N	57	2026-09-19 03:26:00+00	20.291427783511903	85.82198477117487	2026-09-19 12:23:00+00	20.291427783511903	85.82198477117487	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	537
726	2026-09-19 03:09:00+00	testdata.seed	2026-09-19 11:26:00+00	testdata.seed	2026-09-19	f	\N	11	t	\N	17	2026-09-19 03:09:00+00	20.30023289142283	85.82711767876194	2026-09-19 11:26:00+00	20.30023289142283	85.82711767876194	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	497
727	2026-09-19 03:19:00+00	testdata.seed	2026-09-19 13:04:00+00	testdata.seed	2026-09-19	f	\N	12	t	\N	105	2026-09-19 03:19:00+00	20.29504792117919	85.82784029421741	2026-09-19 13:04:00+00	20.29504792117919	85.82784029421741	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	585
728	2026-09-19 04:04:00+00	testdata.seed	2026-09-19 13:41:00+00	testdata.seed	2026-09-19	f	\N	13	t	\N	97	2026-09-19 04:04:00+00	20.30508483224444	85.82710960294813	2026-09-19 13:41:00+00	20.30508483224444	85.82710960294813	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	577
729	2026-09-19 03:29:00+00	testdata.seed	2026-09-19 12:42:00+00	testdata.seed	2026-09-19	f	\N	15	t	\N	73	2026-09-19 03:29:00+00	20.299124090673182	85.82412920994267	2026-09-19 12:42:00+00	20.299124090673182	85.82412920994267	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	553
730	2026-09-19 03:26:00+00	testdata.seed	2026-09-19 12:39:00+00	testdata.seed	2026-09-19	f	\N	16	t	\N	73	2026-09-19 03:26:00+00	20.28741017420875	85.81859199267734	2026-09-19 12:39:00+00	20.28741017420875	85.81859199267734	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	553
731	2026-09-19 03:10:00+00	testdata.seed	2026-09-19 12:00:00+00	testdata.seed	2026-09-19	f	\N	17	t	\N	50	2026-09-19 03:10:00+00	20.304595847174426	85.81592622603262	2026-09-19 12:00:00+00	20.304595847174426	85.81592622603262	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	530
732	2026-09-19 03:26:00+00	testdata.seed	2026-09-19 12:26:00+00	testdata.seed	2026-09-19	f	\N	18	t	\N	60	2026-09-19 03:26:00+00	20.298813822203382	85.82617419724765	2026-09-19 12:26:00+00	20.298813822203382	85.82617419724765	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	540
733	2026-09-21 03:11:00+00	testdata.seed	2026-09-21 12:10:00+00	testdata.seed	2026-09-21	f	\N	10	t	\N	59	2026-09-21 03:11:00+00	20.293140249888346	85.82523519205942	2026-09-21 12:10:00+00	20.293140249888346	85.82523519205942	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	539
734	2026-09-21 03:36:00+00	testdata.seed	2026-09-21 11:30:00+00	testdata.seed	2026-09-21	f	\N	11	t	\N	0	2026-09-21 03:36:00+00	20.28640261448227	85.82221674492298	2026-09-21 11:30:00+00	20.28640261448227	85.82221674492298	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	474
735	2026-09-21 03:27:00+00	testdata.seed	2026-09-21 07:47:00+00	testdata.seed	2026-09-21	f	\N	12	t	\N	0	2026-09-21 03:27:00+00	20.290837715894668	85.82568347975602	2026-09-21 07:47:00+00	20.290837715894668	85.82568347975602	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	260
736	2026-09-21 03:48:00+00	testdata.seed	2026-09-21 12:29:00+00	testdata.seed	2026-09-21	f	\N	13	t	\N	41	2026-09-21 03:48:00+00	20.291678560230668	85.82742281637424	2026-09-21 12:29:00+00	20.291678560230668	85.82742281637424	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	521
737	2026-09-21 03:16:00+00	testdata.seed	2026-09-21 11:08:00+00	testdata.seed	2026-09-21	f	\N	14	t	\N	0	2026-09-21 03:16:00+00	20.2929866087607	85.82945660077823	2026-09-21 11:08:00+00	20.2929866087607	85.82945660077823	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	472
738	2026-09-21 03:36:00+00	testdata.seed	2026-09-21 13:11:00+00	testdata.seed	2026-09-21	f	\N	15	t	\N	95	2026-09-21 03:36:00+00	20.302461560594196	85.83191142670712	2026-09-21 13:11:00+00	20.302461560594196	85.83191142670712	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	575
739	2026-09-21 03:46:00+00	testdata.seed	2026-09-21 11:58:00+00	testdata.seed	2026-09-21	f	\N	16	t	\N	12	2026-09-21 03:46:00+00	20.295999556718783	85.8168074034063	2026-09-21 11:58:00+00	20.295999556718783	85.8168074034063	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	492
740	2026-09-21 04:08:00+00	testdata.seed	2026-09-21 13:18:00+00	testdata.seed	2026-09-21	f	\N	18	t	\N	70	2026-09-21 04:08:00+00	20.294472585575406	85.82583510281721	2026-09-21 13:18:00+00	20.294472585575406	85.82583510281721	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	550
741	2026-09-22 03:50:00+00	testdata.seed	2026-09-22 11:50:00+00	testdata.seed	2026-09-22	f	\N	10	t	\N	0	2026-09-22 03:50:00+00	20.300951649356133	85.82632520717695	2026-09-22 11:50:00+00	20.300951649356133	85.82632520717695	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	480
742	2026-09-22 03:35:00+00	testdata.seed	2026-09-22 11:39:00+00	testdata.seed	2026-09-22	f	\N	11	t	\N	4	2026-09-22 03:35:00+00	20.2936448067304	85.81939517106763	2026-09-22 11:39:00+00	20.2936448067304	85.81939517106763	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	484
743	2026-09-22 03:27:00+00	testdata.seed	2026-09-22 11:56:00+00	testdata.seed	2026-09-22	f	\N	12	t	\N	29	2026-09-22 03:27:00+00	20.30103042283226	85.81470971178598	2026-09-22 11:56:00+00	20.30103042283226	85.81470971178598	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	509
744	2026-09-22 03:27:00+00	testdata.seed	2026-09-22 12:48:00+00	testdata.seed	2026-09-22	f	\N	14	t	\N	81	2026-09-22 03:27:00+00	20.295263669137643	85.81644171074669	2026-09-22 12:48:00+00	20.295263669137643	85.81644171074669	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	561
745	2026-09-22 03:25:00+00	testdata.seed	2026-09-22 12:32:00+00	testdata.seed	2026-09-22	f	\N	15	t	\N	67	2026-09-22 03:25:00+00	20.305190058431418	85.83315495438309	2026-09-22 12:32:00+00	20.305190058431418	85.83315495438309	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	547
746	2026-09-22 03:13:00+00	testdata.seed	2026-09-22 11:19:00+00	testdata.seed	2026-09-22	f	\N	16	t	\N	6	2026-09-22 03:13:00+00	20.2861795399566	85.82504914762245	2026-09-22 11:19:00+00	20.2861795399566	85.82504914762245	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	486
747	2026-09-22 03:37:00+00	testdata.seed	2026-09-22 11:29:00+00	testdata.seed	2026-09-22	f	\N	17	t	\N	0	2026-09-22 03:37:00+00	20.294986200876313	85.82040979322022	2026-09-22 11:29:00+00	20.294986200876313	85.82040979322022	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	472
748	2026-09-22 03:05:00+00	testdata.seed	2026-09-22 11:51:00+00	testdata.seed	2026-09-22	f	\N	18	t	\N	46	2026-09-22 03:05:00+00	20.29784523176573	85.81642466560415	2026-09-22 11:51:00+00	20.29784523176573	85.81642466560415	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	526
749	2026-09-23 04:01:00+00	testdata.seed	2026-09-23 13:34:00+00	testdata.seed	2026-09-23	f	\N	9	t	\N	93	2026-09-23 04:01:00+00	20.287465132159856	85.82220411922832	2026-09-23 13:34:00+00	20.287465132159856	85.82220411922832	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	573
750	2026-09-23 04:01:00+00	testdata.seed	2026-09-23 13:24:00+00	testdata.seed	2026-09-23	f	\N	10	t	\N	83	2026-09-23 04:01:00+00	20.304904518108195	85.82044796363277	2026-09-23 13:24:00+00	20.304904518108195	85.82044796363277	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	563
751	2026-09-23 03:57:00+00	testdata.seed	2026-09-23 12:47:00+00	testdata.seed	2026-09-23	f	\N	11	t	\N	50	2026-09-23 03:57:00+00	20.29202887518704	85.82076299348743	2026-09-23 12:47:00+00	20.29202887518704	85.82076299348743	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	530
752	2026-09-23 03:08:00+00	testdata.seed	2026-09-23 11:24:00+00	testdata.seed	2026-09-23	f	\N	12	t	\N	16	2026-09-23 03:08:00+00	20.29036652237608	85.82848109231807	2026-09-23 11:24:00+00	20.29036652237608	85.82848109231807	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	496
753	2026-09-23 03:56:00+00	testdata.seed	2026-09-23 12:14:00+00	testdata.seed	2026-09-23	f	\N	13	t	\N	18	2026-09-23 03:56:00+00	20.30345259424036	85.82779383109889	2026-09-23 12:14:00+00	20.30345259424036	85.82779383109889	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	498
754	2026-09-23 03:17:00+00	testdata.seed	2026-09-23 11:36:00+00	testdata.seed	2026-09-23	f	\N	14	t	\N	19	2026-09-23 03:17:00+00	20.293803242768114	85.82653104247677	2026-09-23 11:36:00+00	20.293803242768114	85.82653104247677	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	499
755	2026-09-23 03:55:00+00	testdata.seed	2026-09-23 12:11:00+00	testdata.seed	2026-09-23	f	\N	15	t	\N	16	2026-09-23 03:55:00+00	20.29842837968306	85.82055759231925	2026-09-23 12:11:00+00	20.29842837968306	85.82055759231925	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	496
756	2026-09-23 03:53:00+00	testdata.seed	2026-09-23 13:11:00+00	testdata.seed	2026-09-23	f	\N	16	t	\N	78	2026-09-23 03:53:00+00	20.291373116878813	85.83181277285847	2026-09-23 13:11:00+00	20.291373116878813	85.83181277285847	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	558
757	2026-09-23 03:27:00+00	testdata.seed	2026-09-23 12:22:00+00	testdata.seed	2026-09-23	f	\N	17	t	\N	55	2026-09-23 03:27:00+00	20.292140492510413	85.8291987123223	2026-09-23 12:22:00+00	20.292140492510413	85.8291987123223	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	535
758	2026-09-23 03:43:00+00	testdata.seed	2026-09-23 11:54:00+00	testdata.seed	2026-09-23	f	\N	18	t	\N	11	2026-09-23 03:43:00+00	20.30305451713063	85.8279027866394	2026-09-23 11:54:00+00	20.30305451713063	85.8279027866394	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	491
759	2026-09-24 03:53:00+00	testdata.seed	2026-09-24 13:04:00+00	testdata.seed	2026-09-24	f	\N	9	t	\N	71	2026-09-24 03:53:00+00	20.296037917840618	85.8156834838408	2026-09-24 13:04:00+00	20.296037917840618	85.8156834838408	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	551
760	2026-09-24 03:09:00+00	testdata.seed	2026-09-24 12:41:00+00	testdata.seed	2026-09-24	f	\N	10	t	\N	92	2026-09-24 03:09:00+00	20.298032525264297	85.821248794997	2026-09-24 12:41:00+00	20.298032525264297	85.821248794997	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	572
761	2026-09-24 03:57:00+00	testdata.seed	2026-09-24 12:15:00+00	testdata.seed	2026-09-24	f	\N	11	t	\N	18	2026-09-24 03:57:00+00	20.305780463625663	85.82708874995737	2026-09-24 12:15:00+00	20.305780463625663	85.82708874995737	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	498
762	2026-09-24 04:10:00+00	testdata.seed	2026-09-24 12:36:00+00	testdata.seed	2026-09-24	f	\N	12	t	\N	26	2026-09-24 04:10:00+00	20.302121225402477	85.83112128134918	2026-09-24 12:36:00+00	20.302121225402477	85.83112128134918	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	506
763	2026-09-24 03:49:00+00	testdata.seed	2026-09-24 13:25:00+00	testdata.seed	2026-09-24	f	\N	13	t	\N	96	2026-09-24 03:49:00+00	20.305899835734177	85.82952476459586	2026-09-24 13:25:00+00	20.305899835734177	85.82952476459586	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	576
764	2026-09-24 03:06:00+00	testdata.seed	2026-09-24 11:49:00+00	testdata.seed	2026-09-24	f	\N	14	t	\N	43	2026-09-24 03:06:00+00	20.29661363802392	85.82224821171505	2026-09-24 11:49:00+00	20.29661363802392	85.82224821171505	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	523
765	2026-09-24 03:51:00+00	testdata.seed	2026-09-24 13:30:00+00	testdata.seed	2026-09-24	f	\N	15	t	\N	99	2026-09-24 03:51:00+00	20.305003343945792	85.81938007285584	2026-09-24 13:30:00+00	20.305003343945792	85.81938007285584	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	579
766	2026-09-24 03:50:00+00	testdata.seed	2026-09-24 13:30:00+00	testdata.seed	2026-09-24	f	\N	16	t	\N	100	2026-09-24 03:50:00+00	20.30096184565202	85.83193246570664	2026-09-24 13:30:00+00	20.30096184565202	85.83193246570664	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	580
767	2026-09-24 03:32:00+00	testdata.seed	2026-09-24 07:53:00+00	testdata.seed	2026-09-24	f	\N	17	t	\N	0	2026-09-24 03:32:00+00	20.29591059053805	85.8223719501902	2026-09-24 07:53:00+00	20.29591059053805	85.8223719501902	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	261
768	2026-09-24 03:25:00+00	testdata.seed	2026-09-24 12:10:00+00	testdata.seed	2026-09-24	f	\N	18	t	\N	45	2026-09-24 03:25:00+00	20.29636097926341	85.82197988537418	2026-09-24 12:10:00+00	20.29636097926341	85.82197988537418	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	525
769	2026-09-25 03:17:00+00	testdata.seed	2026-09-25 11:21:00+00	testdata.seed	2026-09-25	f	\N	9	t	\N	4	2026-09-25 03:17:00+00	20.29044694668614	85.81696248013635	2026-09-25 11:21:00+00	20.29044694668614	85.81696248013635	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	484
770	2026-09-25 03:17:00+00	testdata.seed	2026-09-25 12:00:00+00	testdata.seed	2026-09-25	f	\N	10	t	\N	43	2026-09-25 03:17:00+00	20.29080012311953	85.82071211229227	2026-09-25 12:00:00+00	20.29080012311953	85.82071211229227	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	523
771	2026-09-25 03:48:00+00	testdata.seed	2026-09-25 13:02:00+00	testdata.seed	2026-09-25	f	\N	12	t	\N	74	2026-09-25 03:48:00+00	20.289113615527885	85.8270467932841	2026-09-25 13:02:00+00	20.289113615527885	85.8270467932841	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	554
772	2026-09-25 03:18:00+00	testdata.seed	2026-09-25 07:40:00+00	testdata.seed	2026-09-25	f	\N	13	t	\N	0	2026-09-25 03:18:00+00	20.303583570396565	85.82558909232317	2026-09-25 07:40:00+00	20.303583570396565	85.82558909232317	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	262
773	2026-09-25 03:28:00+00	testdata.seed	2026-09-25 11:33:00+00	testdata.seed	2026-09-25	f	\N	14	t	\N	5	2026-09-25 03:28:00+00	20.28783190539277	85.81923392011961	2026-09-25 11:33:00+00	20.28783190539277	85.81923392011961	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	485
774	2026-09-25 03:17:00+00	testdata.seed	2026-09-25 13:04:00+00	testdata.seed	2026-09-25	f	\N	15	t	\N	107	2026-09-25 03:17:00+00	20.306060740588716	85.83041323107207	2026-09-25 13:04:00+00	20.306060740588716	85.83041323107207	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	587
775	2026-09-25 03:21:00+00	testdata.seed	2026-09-25 11:22:00+00	testdata.seed	2026-09-25	f	\N	16	t	\N	1	2026-09-25 03:21:00+00	20.286511853594444	85.82377541962609	2026-09-25 11:22:00+00	20.286511853594444	85.82377541962609	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	481
776	2026-09-25 03:13:00+00	testdata.seed	2026-09-25 11:59:00+00	testdata.seed	2026-09-25	f	\N	17	t	\N	46	2026-09-25 03:13:00+00	20.296057467475734	85.82347640443975	2026-09-25 11:59:00+00	20.296057467475734	85.82347640443975	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	526
777	2026-09-25 03:17:00+00	testdata.seed	2026-09-25 11:13:00+00	testdata.seed	2026-09-25	f	\N	18	t	\N	0	2026-09-25 03:17:00+00	20.294253048631756	85.8230629940987	2026-09-25 11:13:00+00	20.294253048631756	85.8230629940987	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	476
778	2026-09-26 03:36:00+00	testdata.seed	2026-09-26 08:13:00+00	testdata.seed	2026-09-26	f	\N	9	t	\N	0	2026-09-26 03:36:00+00	20.288279512433718	85.83352378859652	2026-09-26 08:13:00+00	20.288279512433718	85.83352378859652	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	277
779	2026-09-26 03:44:00+00	testdata.seed	2026-09-26 12:07:00+00	testdata.seed	2026-09-26	f	\N	11	t	\N	23	2026-09-26 03:44:00+00	20.301620439118373	85.82319306084304	2026-09-26 12:07:00+00	20.301620439118373	85.82319306084304	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	503
780	2026-09-26 03:33:00+00	testdata.seed	2026-09-26 08:06:00+00	testdata.seed	2026-09-26	f	\N	12	t	\N	0	2026-09-26 03:33:00+00	20.30475361239797	85.81601618710317	2026-09-26 08:06:00+00	20.30475361239797	85.81601618710317	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	273
781	2026-09-26 03:15:00+00	testdata.seed	2026-09-26 12:18:00+00	testdata.seed	2026-09-26	f	\N	13	t	\N	63	2026-09-26 03:15:00+00	20.301466244110138	85.81978424118745	2026-09-26 12:18:00+00	20.301466244110138	85.81978424118745	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	543
782	2026-09-26 03:44:00+00	testdata.seed	2026-09-26 12:03:00+00	testdata.seed	2026-09-26	f	\N	14	t	\N	19	2026-09-26 03:44:00+00	20.30093277959001	85.8265967870241	2026-09-26 12:03:00+00	20.30093277959001	85.8265967870241	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	499
783	2026-09-26 03:58:00+00	testdata.seed	2026-09-26 12:20:00+00	testdata.seed	2026-09-26	f	\N	15	t	\N	22	2026-09-26 03:58:00+00	20.286781066297817	85.82669195429261	2026-09-26 12:20:00+00	20.286781066297817	85.82669195429261	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	502
784	2026-09-26 03:42:00+00	testdata.seed	2026-09-26 12:24:00+00	testdata.seed	2026-09-26	f	\N	16	t	\N	42	2026-09-26 03:42:00+00	20.300869169070168	85.83188247487853	2026-09-26 12:24:00+00	20.300869169070168	85.83188247487853	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	522
785	2026-09-26 04:01:00+00	testdata.seed	2026-09-26 12:11:00+00	testdata.seed	2026-09-26	f	\N	17	t	\N	10	2026-09-26 04:01:00+00	20.29325643954497	85.8248441948159	2026-09-26 12:11:00+00	20.29325643954497	85.8248441948159	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	490
786	2026-09-26 03:44:00+00	testdata.seed	2026-09-26 11:48:00+00	testdata.seed	2026-09-26	f	\N	18	t	\N	4	2026-09-26 03:44:00+00	20.30354457239008	85.81943587344914	2026-09-26 11:48:00+00	20.30354457239008	85.81943587344914	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	484
787	2026-09-28 03:48:00+00	testdata.seed	2026-09-28 13:07:00+00	testdata.seed	2026-09-28	f	\N	9	t	\N	79	2026-09-28 03:48:00+00	20.292464503462316	85.83292206656338	2026-09-28 13:07:00+00	20.292464503462316	85.83292206656338	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	559
788	2026-09-28 03:48:00+00	testdata.seed	2026-09-28 12:29:00+00	testdata.seed	2026-09-28	f	\N	10	t	\N	41	2026-09-28 03:48:00+00	20.29903907529478	85.82674538109627	2026-09-28 12:29:00+00	20.29903907529478	85.82674538109627	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	521
789	2026-09-28 03:18:00+00	testdata.seed	2026-09-28 11:55:00+00	testdata.seed	2026-09-28	f	\N	11	t	\N	37	2026-09-28 03:18:00+00	20.3034875011241	85.8343539731548	2026-09-28 11:55:00+00	20.3034875011241	85.8343539731548	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	517
790	2026-09-28 04:02:00+00	testdata.seed	2026-09-28 13:06:00+00	testdata.seed	2026-09-28	f	\N	12	t	\N	64	2026-09-28 04:02:00+00	20.29258876377484	85.82204818564031	2026-09-28 13:06:00+00	20.29258876377484	85.82204818564031	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	544
791	2026-09-28 03:49:00+00	testdata.seed	2026-09-28 13:20:00+00	testdata.seed	2026-09-28	f	\N	15	t	\N	91	2026-09-28 03:49:00+00	20.291121781590927	85.82409609240443	2026-09-28 13:20:00+00	20.291121781590927	85.82409609240443	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	571
792	2026-09-28 04:04:00+00	testdata.seed	2026-09-28 11:59:00+00	testdata.seed	2026-09-28	f	\N	16	t	\N	0	2026-09-28 04:04:00+00	20.298163796970716	85.83177347265318	2026-09-28 11:59:00+00	20.298163796970716	85.83177347265318	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	475
793	2026-09-28 03:11:00+00	testdata.seed	2026-09-28 11:15:00+00	testdata.seed	2026-09-28	f	\N	17	t	\N	4	2026-09-28 03:11:00+00	20.301492955888936	85.82313510925496	2026-09-28 11:15:00+00	20.301492955888936	85.82313510925496	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	484
794	2026-09-28 03:37:00+00	testdata.seed	2026-09-28 11:27:00+00	testdata.seed	2026-09-28	f	\N	18	t	\N	0	2026-09-28 03:37:00+00	20.290224794336897	85.81565339295237	2026-09-28 11:27:00+00	20.290224794336897	85.81565339295237	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	470
795	2026-09-29 03:11:00+00	testdata.seed	2026-09-29 12:31:00+00	testdata.seed	2026-09-29	f	\N	9	t	\N	80	2026-09-29 03:11:00+00	20.293442408438793	85.8318886899592	2026-09-29 12:31:00+00	20.293442408438793	85.8318886899592	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	560
796	2026-09-29 04:03:00+00	testdata.seed	2026-09-29 12:06:00+00	testdata.seed	2026-09-29	f	\N	10	t	\N	3	2026-09-29 04:03:00+00	20.29961685890742	85.82523118336739	2026-09-29 12:06:00+00	20.29961685890742	85.82523118336739	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	483
797	2026-09-29 03:11:00+00	testdata.seed	2026-09-29 11:38:00+00	testdata.seed	2026-09-29	f	\N	11	t	\N	27	2026-09-29 03:11:00+00	20.28863878177823	85.83198350775515	2026-09-29 11:38:00+00	20.28863878177823	85.83198350775515	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	507
798	2026-09-29 03:13:00+00	testdata.seed	2026-09-29 12:59:00+00	testdata.seed	2026-09-29	f	\N	12	t	\N	106	2026-09-29 03:13:00+00	20.288197932963705	85.83035569785116	2026-09-29 12:59:00+00	20.288197932963705	85.83035569785116	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	586
799	2026-09-29 03:54:00+00	testdata.seed	2026-09-29 11:48:00+00	testdata.seed	2026-09-29	f	\N	13	t	\N	0	2026-09-29 03:54:00+00	20.28883854917896	85.83390341008216	2026-09-29 11:48:00+00	20.28883854917896	85.83390341008216	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	474
800	2026-09-29 03:08:00+00	testdata.seed	2026-09-29 12:34:00+00	testdata.seed	2026-09-29	f	\N	15	t	\N	86	2026-09-29 03:08:00+00	20.301508361831626	85.82024150210752	2026-09-29 12:34:00+00	20.301508361831626	85.82024150210752	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	566
801	2026-09-29 04:01:00+00	testdata.seed	2026-09-29 12:15:00+00	testdata.seed	2026-09-29	f	\N	16	t	\N	14	2026-09-29 04:01:00+00	20.304715825779894	85.82279306651826	2026-09-29 12:15:00+00	20.304715825779894	85.82279306651826	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	494
802	2026-09-29 03:26:00+00	testdata.seed	2026-09-29 12:33:00+00	testdata.seed	2026-09-29	f	\N	17	t	\N	67	2026-09-29 03:26:00+00	20.29404392715631	85.81547648696132	2026-09-29 12:33:00+00	20.29404392715631	85.81547648696132	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	547
803	2026-09-29 03:57:00+00	testdata.seed	2026-09-29 13:32:00+00	testdata.seed	2026-09-29	f	\N	18	t	\N	95	2026-09-29 03:57:00+00	20.295659791749877	85.82721162891924	2026-09-29 13:32:00+00	20.295659791749877	85.82721162891924	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	575
804	2026-09-30 03:05:00+00	testdata.seed	2026-09-30 11:31:00+00	testdata.seed	2026-09-30	f	\N	9	t	\N	26	2026-09-30 03:05:00+00	20.301665357026593	85.81639055931512	2026-09-30 11:31:00+00	20.301665357026593	85.81639055931512	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	506
805	2026-09-30 03:29:00+00	testdata.seed	2026-09-30 11:53:00+00	testdata.seed	2026-09-30	f	\N	10	t	\N	24	2026-09-30 03:29:00+00	20.305367108103688	85.82373992656527	2026-09-30 11:53:00+00	20.305367108103688	85.82373992656527	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	504
806	2026-09-30 03:31:00+00	testdata.seed	2026-09-30 12:02:00+00	testdata.seed	2026-09-30	f	\N	11	t	\N	31	2026-09-30 03:31:00+00	20.28928457093283	85.83052666611816	2026-09-30 12:02:00+00	20.28928457093283	85.83052666611816	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	511
807	2026-09-30 03:18:00+00	testdata.seed	2026-09-30 11:32:00+00	testdata.seed	2026-09-30	f	\N	12	t	\N	14	2026-09-30 03:18:00+00	20.295426254932003	85.816041190648	2026-09-30 11:32:00+00	20.295426254932003	85.816041190648	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	494
808	2026-09-30 03:14:00+00	testdata.seed	2026-09-30 12:53:00+00	testdata.seed	2026-09-30	f	\N	13	t	\N	99	2026-09-30 03:14:00+00	20.30598752737791	85.82184092378273	2026-09-30 12:53:00+00	20.30598752737791	85.82184092378273	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	579
809	2026-09-30 03:40:00+00	testdata.seed	2026-09-30 12:40:00+00	testdata.seed	2026-09-30	f	\N	14	t	\N	60	2026-09-30 03:40:00+00	20.290477031951312	85.82130365268232	2026-09-30 12:40:00+00	20.290477031951312	85.82130365268232	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	540
810	2026-09-30 03:19:00+00	testdata.seed	2026-09-30 08:03:00+00	testdata.seed	2026-09-30	f	\N	15	t	\N	0	2026-09-30 03:19:00+00	20.287563156147257	85.81900317196012	2026-09-30 08:03:00+00	20.287563156147257	85.81900317196012	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	284
811	2026-09-30 03:22:00+00	testdata.seed	2026-09-30 11:33:00+00	testdata.seed	2026-09-30	f	\N	16	t	\N	11	2026-09-30 03:22:00+00	20.28909337822112	85.82554589227617	2026-09-30 11:33:00+00	20.28909337822112	85.82554589227617	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	491
812	2026-09-30 03:54:00+00	testdata.seed	2026-09-30 12:16:00+00	testdata.seed	2026-09-30	f	\N	17	t	\N	22	2026-09-30 03:54:00+00	20.297859668685007	85.82391791957068	2026-09-30 12:16:00+00	20.297859668685007	85.82391791957068	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	502
813	2026-09-30 03:27:00+00	testdata.seed	2026-09-30 13:17:00+00	testdata.seed	2026-09-30	f	\N	18	t	\N	110	2026-09-30 03:27:00+00	20.29329260625149	85.81579169641576	2026-09-30 13:17:00+00	20.29329260625149	85.81579169641576	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	590
814	2026-10-01 03:22:00+00	testdata.seed	2026-10-01 12:31:00+00	testdata.seed	2026-10-01	f	\N	9	t	\N	69	2026-10-01 03:22:00+00	20.305954217661466	85.83046634879432	2026-10-01 12:31:00+00	20.305954217661466	85.83046634879432	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	549
815	2026-10-01 03:11:00+00	testdata.seed	2026-10-01 12:12:00+00	testdata.seed	2026-10-01	f	\N	10	t	\N	61	2026-10-01 03:11:00+00	20.29300297094695	85.83321021110211	2026-10-01 12:12:00+00	20.29300297094695	85.83321021110211	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	541
816	2026-10-01 04:05:00+00	testdata.seed	2026-10-01 13:16:00+00	testdata.seed	2026-10-01	f	\N	11	t	\N	71	2026-10-01 04:05:00+00	20.304536791603866	85.8328430685558	2026-10-01 13:16:00+00	20.304536791603866	85.8328430685558	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	551
817	2026-10-01 04:03:00+00	testdata.seed	2026-10-01 12:43:00+00	testdata.seed	2026-10-01	f	\N	12	t	\N	40	2026-10-01 04:03:00+00	20.30388827887623	85.8334752422231	2026-10-01 12:43:00+00	20.30388827887623	85.8334752422231	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	520
818	2026-10-01 03:31:00+00	testdata.seed	2026-10-01 12:00:00+00	testdata.seed	2026-10-01	f	\N	13	t	\N	29	2026-10-01 03:31:00+00	20.28857091967738	85.83385252870289	2026-10-01 12:00:00+00	20.28857091967738	85.83385252870289	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	509
819	2026-10-01 03:14:00+00	testdata.seed	2026-10-01 12:05:00+00	testdata.seed	2026-10-01	f	\N	14	t	\N	51	2026-10-01 03:14:00+00	20.292424178022735	85.82047283782526	2026-10-01 12:05:00+00	20.292424178022735	85.82047283782526	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	531
820	2026-10-01 03:11:00+00	testdata.seed	2026-10-01 12:59:00+00	testdata.seed	2026-10-01	f	\N	15	t	\N	108	2026-10-01 03:11:00+00	20.287458803852065	85.82962721500323	2026-10-01 12:59:00+00	20.287458803852065	85.82962721500323	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	588
821	2026-10-01 03:30:00+00	testdata.seed	2026-10-01 07:52:00+00	testdata.seed	2026-10-01	f	\N	16	t	\N	0	2026-10-01 03:30:00+00	20.304842802223597	85.81472662118526	2026-10-01 07:52:00+00	20.304842802223597	85.81472662118526	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	262
822	2026-10-01 03:30:00+00	testdata.seed	2026-10-01 11:23:00+00	testdata.seed	2026-10-01	f	\N	17	t	\N	0	2026-10-01 03:30:00+00	20.29862202821386	85.82086789084879	2026-10-01 11:23:00+00	20.29862202821386	85.82086789084879	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	473
823	2026-10-01 03:57:00+00	testdata.seed	2026-10-01 13:14:00+00	testdata.seed	2026-10-01	f	\N	18	t	\N	77	2026-10-01 03:57:00+00	20.29278701016018	85.82941803193324	2026-10-01 13:14:00+00	20.29278701016018	85.82941803193324	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	557
824	2026-10-03 03:50:00+00	testdata.seed	2026-10-03 13:27:00+00	testdata.seed	2026-10-03	f	\N	9	t	\N	97	2026-10-03 03:50:00+00	20.299622102322548	85.82884242568795	2026-10-03 13:27:00+00	20.299622102322548	85.82884242568795	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	577
825	2026-10-03 04:07:00+00	testdata.seed	2026-10-03 13:25:00+00	testdata.seed	2026-10-03	f	\N	10	t	\N	78	2026-10-03 04:07:00+00	20.29467902378772	85.82700712165999	2026-10-03 13:25:00+00	20.29467902378772	85.82700712165999	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	558
826	2026-10-03 03:51:00+00	testdata.seed	2026-10-03 12:06:00+00	testdata.seed	2026-10-03	f	\N	11	t	\N	15	2026-10-03 03:51:00+00	20.2969325995412	85.81958016222042	2026-10-03 12:06:00+00	20.2969325995412	85.81958016222042	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	495
827	2026-10-03 03:49:00+00	testdata.seed	2026-10-03 13:21:00+00	testdata.seed	2026-10-03	f	\N	12	t	\N	92	2026-10-03 03:49:00+00	20.294150599476293	85.83170164578604	2026-10-03 13:21:00+00	20.294150599476293	85.83170164578604	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	572
828	2026-10-03 03:07:00+00	testdata.seed	2026-10-03 07:44:00+00	testdata.seed	2026-10-03	f	\N	13	t	\N	0	2026-10-03 03:07:00+00	20.2954143932422	85.82814371553843	2026-10-03 07:44:00+00	20.2954143932422	85.82814371553843	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	277
829	2026-10-03 03:10:00+00	testdata.seed	2026-10-03 12:00:00+00	testdata.seed	2026-10-03	f	\N	14	t	\N	50	2026-10-03 03:10:00+00	20.28901421441251	85.8276903695275	2026-10-03 12:00:00+00	20.28901421441251	85.8276903695275	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	530
830	2026-10-03 03:50:00+00	testdata.seed	2026-10-03 11:55:00+00	testdata.seed	2026-10-03	f	\N	15	t	\N	5	2026-10-03 03:50:00+00	20.291384289735234	85.81935904863815	2026-10-03 11:55:00+00	20.291384289735234	85.81935904863815	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	485
831	2026-10-03 03:31:00+00	testdata.seed	2026-10-03 11:56:00+00	testdata.seed	2026-10-03	f	\N	16	t	\N	25	2026-10-03 03:31:00+00	20.305824147947636	85.82370320852922	2026-10-03 11:56:00+00	20.305824147947636	85.82370320852922	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	505
832	2026-10-03 03:20:00+00	testdata.seed	2026-10-03 11:14:00+00	testdata.seed	2026-10-03	f	\N	17	t	\N	0	2026-10-03 03:20:00+00	20.300900108666838	85.8250504243783	2026-10-03 11:14:00+00	20.300900108666838	85.8250504243783	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	474
833	2026-10-03 03:55:00+00	testdata.seed	2026-10-03 13:40:00+00	testdata.seed	2026-10-03	f	\N	18	t	\N	105	2026-10-03 03:55:00+00	20.302151990232687	85.82735303430741	2026-10-03 13:40:00+00	20.302151990232687	85.82735303430741	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	585
834	2026-10-05 03:43:00+00	testdata.seed	2026-10-05 11:55:00+00	testdata.seed	2026-10-05	f	\N	9	t	\N	12	2026-10-05 03:43:00+00	20.292254995523532	85.82311596573683	2026-10-05 11:55:00+00	20.292254995523532	85.82311596573683	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	492
835	2026-10-05 04:00:00+00	testdata.seed	2026-10-05 13:01:00+00	testdata.seed	2026-10-05	f	\N	10	t	\N	61	2026-10-05 04:00:00+00	20.29475039351596	85.81628844442912	2026-10-05 13:01:00+00	20.29475039351596	85.81628844442912	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	541
836	2026-10-05 03:52:00+00	testdata.seed	2026-10-05 13:33:00+00	testdata.seed	2026-10-05	f	\N	11	t	\N	101	2026-10-05 03:52:00+00	20.290402655102003	85.82537212111629	2026-10-05 13:33:00+00	20.290402655102003	85.82537212111629	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	581
837	2026-10-05 04:07:00+00	testdata.seed	2026-10-05 12:30:00+00	testdata.seed	2026-10-05	f	\N	12	t	\N	23	2026-10-05 04:07:00+00	20.301545221411782	85.83406869836364	2026-10-05 12:30:00+00	20.301545221411782	85.83406869836364	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	503
838	2026-10-05 03:47:00+00	testdata.seed	2026-10-05 12:47:00+00	testdata.seed	2026-10-05	f	\N	13	t	\N	60	2026-10-05 03:47:00+00	20.287877369209497	85.81839072324927	2026-10-05 12:47:00+00	20.287877369209497	85.81839072324927	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	540
839	2026-10-05 03:15:00+00	testdata.seed	2026-10-05 12:03:00+00	testdata.seed	2026-10-05	f	\N	14	t	\N	48	2026-10-05 03:15:00+00	20.289616206625194	85.82893580951895	2026-10-05 12:03:00+00	20.289616206625194	85.82893580951895	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	528
840	2026-10-05 03:44:00+00	testdata.seed	2026-10-05 12:53:00+00	testdata.seed	2026-10-05	f	\N	15	t	\N	69	2026-10-05 03:44:00+00	20.29422506354846	85.8313336526237	2026-10-05 12:53:00+00	20.29422506354846	85.8313336526237	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	549
841	2026-10-05 03:42:00+00	testdata.seed	2026-10-05 13:00:00+00	testdata.seed	2026-10-05	f	\N	18	t	\N	78	2026-10-05 03:42:00+00	20.287935572068513	85.81542525069057	2026-10-05 13:00:00+00	20.287935572068513	85.81542525069057	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	558
842	2026-10-06 04:04:00+00	testdata.seed	2026-10-06 12:37:00+00	testdata.seed	2026-10-06	f	\N	9	t	\N	33	2026-10-06 04:04:00+00	20.300007292009806	85.8158461348058	2026-10-06 12:37:00+00	20.300007292009806	85.8158461348058	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	513
843	2026-10-06 04:10:00+00	testdata.seed	2026-10-06 12:55:00+00	testdata.seed	2026-10-06	f	\N	10	t	\N	45	2026-10-06 04:10:00+00	20.300994819157484	85.82287846340112	2026-10-06 12:55:00+00	20.300994819157484	85.82287846340112	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	525
844	2026-10-06 03:40:00+00	testdata.seed	2026-10-06 07:57:00+00	testdata.seed	2026-10-06	f	\N	11	t	\N	0	2026-10-06 03:40:00+00	20.300214064880482	85.82493152360107	2026-10-06 07:57:00+00	20.300214064880482	85.82493152360107	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	257
845	2026-10-06 03:46:00+00	testdata.seed	2026-10-06 13:19:00+00	testdata.seed	2026-10-06	f	\N	12	t	\N	93	2026-10-06 03:46:00+00	20.297642434679563	85.82085165884334	2026-10-06 13:19:00+00	20.297642434679563	85.82085165884334	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	573
846	2026-10-06 03:39:00+00	testdata.seed	2026-10-06 11:30:00+00	testdata.seed	2026-10-06	f	\N	13	t	\N	0	2026-10-06 03:39:00+00	20.2996907046919	85.83270758792314	2026-10-06 11:30:00+00	20.2996907046919	85.83270758792314	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	471
847	2026-10-06 03:40:00+00	testdata.seed	2026-10-06 13:09:00+00	testdata.seed	2026-10-06	f	\N	14	t	\N	89	2026-10-06 03:40:00+00	20.295721328007943	85.82369609173892	2026-10-06 13:09:00+00	20.295721328007943	85.82369609173892	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	569
848	2026-10-06 03:14:00+00	testdata.seed	2026-10-06 12:42:00+00	testdata.seed	2026-10-06	f	\N	15	t	\N	88	2026-10-06 03:14:00+00	20.29709043728841	85.81981785425603	2026-10-06 12:42:00+00	20.29709043728841	85.81981785425603	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	568
849	2026-10-06 03:06:00+00	testdata.seed	2026-10-06 11:18:00+00	testdata.seed	2026-10-06	f	\N	17	t	\N	12	2026-10-06 03:06:00+00	20.293916523606057	85.81635682186754	2026-10-06 11:18:00+00	20.293916523606057	85.81635682186754	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	492
850	2026-10-06 03:05:00+00	testdata.seed	2026-10-06 12:29:00+00	testdata.seed	2026-10-06	f	\N	18	t	\N	84	2026-10-06 03:05:00+00	20.29728280306465	85.81589023304801	2026-10-06 12:29:00+00	20.29728280306465	85.81589023304801	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	564
851	2026-10-07 03:10:00+00	testdata.seed	2026-10-07 12:20:00+00	testdata.seed	2026-10-07	f	\N	9	t	\N	70	2026-10-07 03:10:00+00	20.292369729530023	85.81712135118524	2026-10-07 12:20:00+00	20.292369729530023	85.81712135118524	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	550
852	2026-10-07 04:01:00+00	testdata.seed	2026-10-07 13:29:00+00	testdata.seed	2026-10-07	f	\N	13	t	\N	88	2026-10-07 04:01:00+00	20.2871174714325	85.82954272085482	2026-10-07 13:29:00+00	20.2871174714325	85.82954272085482	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	568
853	2026-10-07 04:08:00+00	testdata.seed	2026-10-07 12:23:00+00	testdata.seed	2026-10-07	f	\N	14	t	\N	15	2026-10-07 04:08:00+00	20.30551046643538	85.815275813665	2026-10-07 12:23:00+00	20.30551046643538	85.815275813665	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	495
854	2026-10-07 03:30:00+00	testdata.seed	2026-10-07 11:24:00+00	testdata.seed	2026-10-07	f	\N	15	t	\N	0	2026-10-07 03:30:00+00	20.292335653538295	85.83420802344435	2026-10-07 11:24:00+00	20.292335653538295	85.83420802344435	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	474
855	2026-10-07 03:17:00+00	testdata.seed	2026-10-07 13:01:00+00	testdata.seed	2026-10-07	f	\N	16	t	\N	104	2026-10-07 03:17:00+00	20.29451017871594	85.82871224272247	2026-10-07 13:01:00+00	20.29451017871594	85.82871224272247	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	584
856	2026-10-07 03:18:00+00	testdata.seed	2026-10-07 11:47:00+00	testdata.seed	2026-10-07	f	\N	17	t	\N	29	2026-10-07 03:18:00+00	20.294114156406863	85.82160949302965	2026-10-07 11:47:00+00	20.294114156406863	85.82160949302965	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	509
857	2026-10-07 03:28:00+00	testdata.seed	2026-10-07 07:39:00+00	testdata.seed	2026-10-07	f	\N	18	t	\N	0	2026-10-07 03:28:00+00	20.291006549231962	85.8193056283515	2026-10-07 07:39:00+00	20.291006549231962	85.8193056283515	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	251
858	2026-10-08 03:05:00+00	testdata.seed	2026-10-08 12:15:00+00	testdata.seed	2026-10-08	f	\N	10	t	\N	70	2026-10-08 03:05:00+00	20.29022337407521	85.83349577766761	2026-10-08 12:15:00+00	20.29022337407521	85.83349577766761	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	550
859	2026-10-08 03:54:00+00	testdata.seed	2026-10-08 12:09:00+00	testdata.seed	2026-10-08	f	\N	11	t	\N	15	2026-10-08 03:54:00+00	20.30120409063743	85.83378223223782	2026-10-08 12:09:00+00	20.30120409063743	85.83378223223782	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	495
860	2026-10-08 04:08:00+00	testdata.seed	2026-10-08 12:10:00+00	testdata.seed	2026-10-08	f	\N	12	t	\N	2	2026-10-08 04:08:00+00	20.292844152442864	85.82152953818117	2026-10-08 12:10:00+00	20.292844152442864	85.82152953818117	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	482
861	2026-10-08 03:36:00+00	testdata.seed	2026-10-08 13:23:00+00	testdata.seed	2026-10-08	f	\N	13	t	\N	107	2026-10-08 03:36:00+00	20.286997734922426	85.83228823345874	2026-10-08 13:23:00+00	20.286997734922426	85.83228823345874	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	587
862	2026-10-08 04:01:00+00	testdata.seed	2026-10-08 11:56:00+00	testdata.seed	2026-10-08	f	\N	14	t	\N	0	2026-10-08 04:01:00+00	20.296323715261284	85.8163713570807	2026-10-08 11:56:00+00	20.296323715261284	85.8163713570807	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	475
863	2026-10-08 04:02:00+00	testdata.seed	2026-10-08 12:52:00+00	testdata.seed	2026-10-08	f	\N	15	t	\N	50	2026-10-08 04:02:00+00	20.286507262275443	85.82128368520539	2026-10-08 12:52:00+00	20.286507262275443	85.82128368520539	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	530
864	2026-10-08 03:27:00+00	testdata.seed	2026-10-08 12:31:00+00	testdata.seed	2026-10-08	f	\N	16	t	\N	64	2026-10-08 03:27:00+00	20.300313211628644	85.81789105743226	2026-10-08 12:31:00+00	20.300313211628644	85.81789105743226	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	544
865	2026-10-08 04:10:00+00	testdata.seed	2026-10-08 12:08:00+00	testdata.seed	2026-10-08	f	\N	17	t	\N	0	2026-10-08 04:10:00+00	20.300794757294263	85.83243411078904	2026-10-08 12:08:00+00	20.300794757294263	85.83243411078904	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	478
866	2026-10-08 03:12:00+00	testdata.seed	2026-10-08 12:49:00+00	testdata.seed	2026-10-08	f	\N	18	t	\N	97	2026-10-08 03:12:00+00	20.288678099070477	85.82423353425924	2026-10-08 12:49:00+00	20.288678099070477	85.82423353425924	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	577
867	2026-10-09 04:10:00+00	testdata.seed	2026-10-09 12:53:00+00	testdata.seed	2026-10-09	f	\N	9	t	\N	43	2026-10-09 04:10:00+00	20.28856008744356	85.825660989236	2026-10-09 12:53:00+00	20.28856008744356	85.825660989236	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	523
868	2026-10-09 03:18:00+00	testdata.seed	2026-10-09 07:46:00+00	testdata.seed	2026-10-09	f	\N	10	t	\N	0	2026-10-09 03:18:00+00	20.305802625943564	85.83300149289119	2026-10-09 07:46:00+00	20.305802625943564	85.83300149289119	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	268
869	2026-10-09 04:05:00+00	testdata.seed	2026-10-09 13:40:00+00	testdata.seed	2026-10-09	f	\N	11	t	\N	95	2026-10-09 04:05:00+00	20.29291619797856	85.81969569688215	2026-10-09 13:40:00+00	20.29291619797856	85.81969569688215	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	575
870	2026-10-09 03:12:00+00	testdata.seed	2026-10-09 11:56:00+00	testdata.seed	2026-10-09	f	\N	12	t	\N	44	2026-10-09 03:12:00+00	20.29400534063698	85.8338357316002	2026-10-09 11:56:00+00	20.29400534063698	85.8338357316002	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	524
871	2026-10-09 03:17:00+00	testdata.seed	2026-10-09 11:57:00+00	testdata.seed	2026-10-09	f	\N	13	t	\N	40	2026-10-09 03:17:00+00	20.29606683678253	85.83022645021062	2026-10-09 11:57:00+00	20.29606683678253	85.83022645021062	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	520
872	2026-10-09 03:45:00+00	testdata.seed	2026-10-09 12:49:00+00	testdata.seed	2026-10-09	f	\N	14	t	\N	64	2026-10-09 03:45:00+00	20.29537673953711	85.81959602405858	2026-10-09 12:49:00+00	20.29537673953711	85.81959602405858	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	544
873	2026-10-09 03:22:00+00	testdata.seed	2026-10-09 11:46:00+00	testdata.seed	2026-10-09	f	\N	15	t	\N	24	2026-10-09 03:22:00+00	20.288473194911358	85.8323832586087	2026-10-09 11:46:00+00	20.288473194911358	85.8323832586087	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	504
874	2026-10-09 03:25:00+00	testdata.seed	2026-10-09 12:03:00+00	testdata.seed	2026-10-09	f	\N	16	t	\N	38	2026-10-09 03:25:00+00	20.291411562750366	85.8307872867266	2026-10-09 12:03:00+00	20.291411562750366	85.8307872867266	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	518
875	2026-10-09 03:57:00+00	testdata.seed	2026-10-09 12:37:00+00	testdata.seed	2026-10-09	f	\N	17	t	\N	40	2026-10-09 03:57:00+00	20.302256776271975	85.82483847016272	2026-10-09 12:37:00+00	20.302256776271975	85.82483847016272	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	520
876	2026-10-09 03:08:00+00	testdata.seed	2026-10-09 12:22:00+00	testdata.seed	2026-10-09	f	\N	18	t	\N	74	2026-10-09 03:08:00+00	20.303273098416884	85.83035321455912	2026-10-09 12:22:00+00	20.303273098416884	85.83035321455912	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	554
877	2026-10-10 03:22:00+00	testdata.seed	2026-10-10 12:42:00+00	testdata.seed	2026-10-10	f	\N	9	t	\N	80	2026-10-10 03:22:00+00	20.300518850140293	85.81758683568707	2026-10-10 12:42:00+00	20.300518850140293	85.81758683568707	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	560
878	2026-10-10 03:42:00+00	testdata.seed	2026-10-10 11:49:00+00	testdata.seed	2026-10-10	f	\N	10	t	\N	7	2026-10-10 03:42:00+00	20.294169572473038	85.824931223247	2026-10-10 11:49:00+00	20.294169572473038	85.824931223247	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	487
879	2026-10-10 03:08:00+00	testdata.seed	2026-10-10 12:38:00+00	testdata.seed	2026-10-10	f	\N	11	t	\N	90	2026-10-10 03:08:00+00	20.30368011172454	85.83044688185959	2026-10-10 12:38:00+00	20.30368011172454	85.83044688185959	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	570
880	2026-10-10 03:51:00+00	testdata.seed	2026-10-10 11:46:00+00	testdata.seed	2026-10-10	f	\N	12	t	\N	0	2026-10-10 03:51:00+00	20.29374206976596	85.83204050567731	2026-10-10 11:46:00+00	20.29374206976596	85.83204050567731	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	475
881	2026-10-10 04:02:00+00	testdata.seed	2026-10-10 11:53:00+00	testdata.seed	2026-10-10	f	\N	13	t	\N	0	2026-10-10 04:02:00+00	20.29207266318234	85.82075621693141	2026-10-10 11:53:00+00	20.29207266318234	85.82075621693141	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	471
882	2026-10-10 03:11:00+00	testdata.seed	2026-10-10 12:46:00+00	testdata.seed	2026-10-10	f	\N	14	t	\N	95	2026-10-10 03:11:00+00	20.288204948644836	85.81912052296843	2026-10-10 12:46:00+00	20.288204948644836	85.81912052296843	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	575
883	2026-10-10 03:48:00+00	testdata.seed	2026-10-10 13:28:00+00	testdata.seed	2026-10-10	f	\N	15	t	\N	100	2026-10-10 03:48:00+00	20.28966054416062	85.82633010345168	2026-10-10 13:28:00+00	20.28966054416062	85.82633010345168	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	580
884	2026-10-10 04:00:00+00	testdata.seed	2026-10-10 13:23:00+00	testdata.seed	2026-10-10	f	\N	16	t	\N	83	2026-10-10 04:00:00+00	20.305015076880842	85.83424659258802	2026-10-10 13:23:00+00	20.305015076880842	85.83424659258802	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	563
885	2026-10-10 03:22:00+00	testdata.seed	2026-10-10 13:09:00+00	testdata.seed	2026-10-10	f	\N	17	t	\N	107	2026-10-10 03:22:00+00	20.29545553392707	85.82840008077515	2026-10-10 13:09:00+00	20.29545553392707	85.82840008077515	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	587
886	2026-10-10 03:22:00+00	testdata.seed	2026-10-10 11:24:00+00	testdata.seed	2026-10-10	f	\N	18	t	\N	2	2026-10-10 03:22:00+00	20.299865997120055	85.82626283618849	2026-10-10 11:24:00+00	20.299865997120055	85.82626283618849	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	482
887	2026-10-12 03:27:00+00	testdata.seed	2026-10-12 11:29:00+00	testdata.seed	2026-10-12	f	\N	9	t	\N	2	2026-10-12 03:27:00+00	20.28990777232775	85.83371813001416	2026-10-12 11:29:00+00	20.28990777232775	85.83371813001416	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	482
888	2026-10-12 04:03:00+00	testdata.seed	2026-10-12 11:58:00+00	testdata.seed	2026-10-12	f	\N	11	t	\N	0	2026-10-12 04:03:00+00	20.28649767804242	85.81706218898495	2026-10-12 11:58:00+00	20.28649767804242	85.81706218898495	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	475
889	2026-10-12 03:55:00+00	testdata.seed	2026-10-12 13:01:00+00	testdata.seed	2026-10-12	f	\N	12	t	\N	66	2026-10-12 03:55:00+00	20.30412626599884	85.8185919897348	2026-10-12 13:01:00+00	20.30412626599884	85.8185919897348	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	546
890	2026-10-12 04:07:00+00	testdata.seed	2026-10-12 12:34:00+00	testdata.seed	2026-10-12	f	\N	13	t	\N	27	2026-10-12 04:07:00+00	20.3016300319784	85.83192136244752	2026-10-12 12:34:00+00	20.3016300319784	85.83192136244752	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	507
891	2026-10-12 03:09:00+00	testdata.seed	2026-10-12 11:07:00+00	testdata.seed	2026-10-12	f	\N	14	t	\N	0	2026-10-12 03:09:00+00	20.2901273862882	85.83336416759285	2026-10-12 11:07:00+00	20.2901273862882	85.83336416759285	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	478
892	2026-10-12 03:11:00+00	testdata.seed	2026-10-12 12:34:00+00	testdata.seed	2026-10-12	f	\N	15	t	\N	83	2026-10-12 03:11:00+00	20.3001652224393	85.83056735811424	2026-10-12 12:34:00+00	20.3001652224393	85.83056735811424	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	563
893	2026-10-12 04:07:00+00	testdata.seed	2026-10-12 12:06:00+00	testdata.seed	2026-10-12	f	\N	16	t	\N	0	2026-10-12 04:07:00+00	20.300592457317954	85.83286907712757	2026-10-12 12:06:00+00	20.300592457317954	85.83286907712757	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	479
894	2026-10-12 03:14:00+00	testdata.seed	2026-10-12 12:26:00+00	testdata.seed	2026-10-12	f	\N	17	t	\N	72	2026-10-12 03:14:00+00	20.288578614027656	85.82974893044046	2026-10-12 12:26:00+00	20.288578614027656	85.82974893044046	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	552
895	2026-10-12 03:33:00+00	testdata.seed	2026-10-12 11:53:00+00	testdata.seed	2026-10-12	f	\N	18	t	\N	20	2026-10-12 03:33:00+00	20.298697679252314	85.81595414105323	2026-10-12 11:53:00+00	20.298697679252314	85.81595414105323	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	500
896	2026-10-13 03:51:00+00	testdata.seed	2026-10-13 11:45:00+00	testdata.seed	2026-10-13	f	\N	9	t	\N	0	2026-10-13 03:51:00+00	20.297990303025415	85.82562360531917	2026-10-13 11:45:00+00	20.297990303025415	85.82562360531917	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	474
897	2026-10-13 03:07:00+00	testdata.seed	2026-10-13 12:35:00+00	testdata.seed	2026-10-13	f	\N	11	t	\N	88	2026-10-13 03:07:00+00	20.28820701336336	85.81957418114212	2026-10-13 12:35:00+00	20.28820701336336	85.81957418114212	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	568
898	2026-10-13 03:14:00+00	testdata.seed	2026-10-13 07:26:00+00	testdata.seed	2026-10-13	f	\N	12	t	\N	0	2026-10-13 03:14:00+00	20.289988990419836	85.82704928513363	2026-10-13 07:26:00+00	20.289988990419836	85.82704928513363	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	252
899	2026-10-13 03:05:00+00	testdata.seed	2026-10-13 11:15:00+00	testdata.seed	2026-10-13	f	\N	14	t	\N	10	2026-10-13 03:05:00+00	20.288275146394145	85.83134473591423	2026-10-13 11:15:00+00	20.288275146394145	85.83134473591423	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	490
900	2026-10-13 03:20:00+00	testdata.seed	2026-10-13 11:20:00+00	testdata.seed	2026-10-13	f	\N	16	t	\N	0	2026-10-13 03:20:00+00	20.29154857807931	85.83243507399219	2026-10-13 11:20:00+00	20.29154857807931	85.83243507399219	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	480
901	2026-10-13 03:37:00+00	testdata.seed	2026-10-13 13:12:00+00	testdata.seed	2026-10-13	f	\N	17	t	\N	95	2026-10-13 03:37:00+00	20.288436143226583	85.82470429625896	2026-10-13 13:12:00+00	20.288436143226583	85.82470429625896	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	575
902	2026-10-13 03:19:00+00	testdata.seed	2026-10-13 12:21:00+00	testdata.seed	2026-10-13	f	\N	18	t	\N	62	2026-10-13 03:19:00+00	20.2864520259054	85.82507396041352	2026-10-13 12:21:00+00	20.2864520259054	85.82507396041352	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	542
903	2026-10-14 04:10:00+00	testdata.seed	2026-10-14 12:51:00+00	testdata.seed	2026-10-14	f	\N	9	t	\N	41	2026-10-14 04:10:00+00	20.3008477536852	85.81581621939334	2026-10-14 12:51:00+00	20.3008477536852	85.81581621939334	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	521
904	2026-10-14 03:21:00+00	testdata.seed	2026-10-14 12:44:00+00	testdata.seed	2026-10-14	f	\N	11	t	\N	83	2026-10-14 03:21:00+00	20.2883767001248	85.82889822958867	2026-10-14 12:44:00+00	20.2883767001248	85.82889822958867	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	563
905	2026-10-14 03:32:00+00	testdata.seed	2026-10-14 12:51:00+00	testdata.seed	2026-10-14	f	\N	12	t	\N	79	2026-10-14 03:32:00+00	20.302297959602257	85.82494260991899	2026-10-14 12:51:00+00	20.302297959602257	85.82494260991899	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	559
906	2026-10-14 03:53:00+00	testdata.seed	2026-10-14 12:09:00+00	testdata.seed	2026-10-14	f	\N	13	t	\N	16	2026-10-14 03:53:00+00	20.295878389750882	85.83249041821642	2026-10-14 12:09:00+00	20.295878389750882	85.83249041821642	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	496
907	2026-10-14 04:04:00+00	testdata.seed	2026-10-14 12:56:00+00	testdata.seed	2026-10-14	f	\N	14	t	\N	52	2026-10-14 04:04:00+00	20.294013172251894	85.8202822885682	2026-10-14 12:56:00+00	20.294013172251894	85.8202822885682	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	532
908	2026-10-14 03:26:00+00	testdata.seed	2026-10-14 11:52:00+00	testdata.seed	2026-10-14	f	\N	16	t	\N	26	2026-10-14 03:26:00+00	20.302961901937046	85.82489221505641	2026-10-14 11:52:00+00	20.302961901937046	85.82489221505641	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	506
909	2026-10-14 03:24:00+00	testdata.seed	2026-10-14 11:46:00+00	testdata.seed	2026-10-14	f	\N	17	t	\N	22	2026-10-14 03:24:00+00	20.288906742453026	85.82344501930929	2026-10-14 11:46:00+00	20.288906742453026	85.82344501930929	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	502
910	2026-10-14 03:14:00+00	testdata.seed	2026-10-14 12:25:00+00	testdata.seed	2026-10-14	f	\N	18	t	\N	71	2026-10-14 03:14:00+00	20.30020548152873	85.82678308749328	2026-10-14 12:25:00+00	20.30020548152873	85.82678308749328	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	551
911	2026-10-15 04:07:00+00	testdata.seed	2026-10-15 12:36:00+00	testdata.seed	2026-10-15	f	\N	9	t	\N	29	2026-10-15 04:07:00+00	20.291202234591836	85.82715329904029	2026-10-15 12:36:00+00	20.291202234591836	85.82715329904029	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	509
912	2026-10-15 03:10:00+00	testdata.seed	2026-10-15 11:35:00+00	testdata.seed	2026-10-15	f	\N	10	t	\N	25	2026-10-15 03:10:00+00	20.30270191267664	85.83291053109592	2026-10-15 11:35:00+00	20.30270191267664	85.83291053109592	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	505
913	2026-10-15 03:33:00+00	testdata.seed	2026-10-15 12:41:00+00	testdata.seed	2026-10-15	f	\N	11	t	\N	68	2026-10-15 03:33:00+00	20.290651160691866	85.82898608667425	2026-10-15 12:41:00+00	20.290651160691866	85.82898608667425	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	548
914	2026-10-15 03:48:00+00	testdata.seed	2026-10-15 11:40:00+00	testdata.seed	2026-10-15	f	\N	12	t	\N	0	2026-10-15 03:48:00+00	20.2917929037831	85.82238165768452	2026-10-15 11:40:00+00	20.2917929037831	85.82238165768452	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	472
915	2026-10-15 03:06:00+00	testdata.seed	2026-10-15 12:09:00+00	testdata.seed	2026-10-15	f	\N	13	t	\N	63	2026-10-15 03:06:00+00	20.29436165185095	85.82125531050967	2026-10-15 12:09:00+00	20.29436165185095	85.82125531050967	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	543
916	2026-10-15 03:33:00+00	testdata.seed	2026-10-15 11:52:00+00	testdata.seed	2026-10-15	f	\N	14	t	\N	19	2026-10-15 03:33:00+00	20.290166582546956	85.82381218444206	2026-10-15 11:52:00+00	20.290166582546956	85.82381218444206	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	499
917	2026-10-15 03:26:00+00	testdata.seed	2026-10-15 12:05:00+00	testdata.seed	2026-10-15	f	\N	15	t	\N	39	2026-10-15 03:26:00+00	20.296975724232823	85.82418302480349	2026-10-15 12:05:00+00	20.296975724232823	85.82418302480349	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	519
918	2026-10-15 03:56:00+00	testdata.seed	2026-10-15 08:24:00+00	testdata.seed	2026-10-15	f	\N	16	t	\N	0	2026-10-15 03:56:00+00	20.2911924030373	85.8224903873546	2026-10-15 08:24:00+00	20.2911924030373	85.8224903873546	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	268
919	2026-10-15 03:10:00+00	testdata.seed	2026-10-15 12:52:00+00	testdata.seed	2026-10-15	f	\N	17	t	\N	102	2026-10-15 03:10:00+00	20.290981186106738	85.8180708685259	2026-10-15 12:52:00+00	20.290981186106738	85.8180708685259	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	582
920	2026-10-16 03:36:00+00	testdata.seed	2026-10-16 13:10:00+00	testdata.seed	2026-10-16	f	\N	9	t	\N	94	2026-10-16 03:36:00+00	20.30319421558949	85.8170494730214	2026-10-16 13:10:00+00	20.30319421558949	85.8170494730214	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	574
921	2026-10-16 03:05:00+00	testdata.seed	2026-10-16 11:56:00+00	testdata.seed	2026-10-16	f	\N	10	t	\N	51	2026-10-16 03:05:00+00	20.292880579297048	85.8245764156271	2026-10-16 11:56:00+00	20.292880579297048	85.8245764156271	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	531
922	2026-10-16 03:50:00+00	testdata.seed	2026-10-16 11:50:00+00	testdata.seed	2026-10-16	f	\N	11	t	\N	0	2026-10-16 03:50:00+00	20.294280880207825	85.82054094066415	2026-10-16 11:50:00+00	20.294280880207825	85.82054094066415	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	480
923	2026-10-16 03:27:00+00	testdata.seed	2026-10-16 11:22:00+00	testdata.seed	2026-10-16	f	\N	13	t	\N	0	2026-10-16 03:27:00+00	20.29932830616626	85.83229518563284	2026-10-16 11:22:00+00	20.29932830616626	85.83229518563284	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	475
924	2026-10-16 03:26:00+00	testdata.seed	2026-10-16 12:59:00+00	testdata.seed	2026-10-16	f	\N	14	t	\N	93	2026-10-16 03:26:00+00	20.289713874321265	85.8261144236365	2026-10-16 12:59:00+00	20.289713874321265	85.8261144236365	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	573
925	2026-10-16 04:01:00+00	testdata.seed	2026-10-16 12:43:00+00	testdata.seed	2026-10-16	f	\N	15	t	\N	42	2026-10-16 04:01:00+00	20.297573024686013	85.81946559034675	2026-10-16 12:43:00+00	20.297573024686013	85.81946559034675	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	522
926	2026-10-16 04:08:00+00	testdata.seed	2026-10-16 12:09:00+00	testdata.seed	2026-10-16	f	\N	16	t	\N	1	2026-10-16 04:08:00+00	20.28834793821673	85.81501908012903	2026-10-16 12:09:00+00	20.28834793821673	85.81501908012903	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	481
927	2026-10-16 04:08:00+00	testdata.seed	2026-10-16 12:50:00+00	testdata.seed	2026-10-16	f	\N	17	t	\N	42	2026-10-16 04:08:00+00	20.299481680104492	85.8150889924133	2026-10-16 12:50:00+00	20.299481680104492	85.8150889924133	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	522
928	2026-10-17 03:21:00+00	testdata.seed	2026-10-17 11:32:00+00	testdata.seed	2026-10-17	f	\N	9	t	\N	11	2026-10-17 03:21:00+00	20.30322478101439	85.83155626450379	2026-10-17 11:32:00+00	20.30322478101439	85.83155626450379	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	491
929	2026-10-17 03:59:00+00	testdata.seed	2026-10-17 08:48:00+00	testdata.seed	2026-10-17	f	\N	11	t	\N	0	2026-10-17 03:59:00+00	20.288995608095625	85.82685522412082	2026-10-17 08:48:00+00	20.288995608095625	85.82685522412082	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	289
930	2026-10-17 03:28:00+00	testdata.seed	2026-10-17 12:21:00+00	testdata.seed	2026-10-17	f	\N	12	t	\N	53	2026-10-17 03:28:00+00	20.29642947229496	85.81552375249593	2026-10-17 12:21:00+00	20.29642947229496	85.81552375249593	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	533
931	2026-10-17 03:24:00+00	testdata.seed	2026-10-17 11:49:00+00	testdata.seed	2026-10-17	f	\N	13	t	\N	25	2026-10-17 03:24:00+00	20.303194770411615	85.81884598476628	2026-10-17 11:49:00+00	20.303194770411615	85.81884598476628	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	505
932	2026-10-17 04:01:00+00	testdata.seed	2026-10-17 12:25:00+00	testdata.seed	2026-10-17	f	\N	14	t	\N	24	2026-10-17 04:01:00+00	20.29460021108011	85.83056862863674	2026-10-17 12:25:00+00	20.29460021108011	85.83056862863674	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	504
933	2026-10-17 03:26:00+00	testdata.seed	2026-10-17 12:36:00+00	testdata.seed	2026-10-17	f	\N	15	t	\N	70	2026-10-17 03:26:00+00	20.290254027568253	85.8231377088277	2026-10-17 12:36:00+00	20.290254027568253	85.8231377088277	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	550
934	2026-10-17 04:01:00+00	testdata.seed	2026-10-17 12:48:00+00	testdata.seed	2026-10-17	f	\N	16	t	\N	47	2026-10-17 04:01:00+00	20.29802322837685	85.8161936250458	2026-10-17 12:48:00+00	20.29802322837685	85.8161936250458	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	527
935	2026-10-17 03:52:00+00	testdata.seed	2026-10-17 08:15:00+00	testdata.seed	2026-10-17	f	\N	17	t	\N	0	2026-10-17 03:52:00+00	20.30327700019397	85.82969272163433	2026-10-17 08:15:00+00	20.30327700019397	85.82969272163433	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	263
936	2026-10-17 04:01:00+00	testdata.seed	2026-10-17 13:13:00+00	testdata.seed	2026-10-17	f	\N	18	t	\N	72	2026-10-17 04:01:00+00	20.30189922297659	85.83406349874403	2026-10-17 13:13:00+00	20.30189922297659	85.83406349874403	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	552
937	2026-10-19 03:22:00+00	testdata.seed	2026-10-19 12:34:00+00	testdata.seed	2026-10-19	f	\N	9	t	\N	72	2026-10-19 03:22:00+00	20.293118596956415	85.8179453843628	2026-10-19 12:34:00+00	20.293118596956415	85.8179453843628	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	552
938	2026-10-19 03:09:00+00	testdata.seed	2026-10-19 12:41:00+00	testdata.seed	2026-10-19	f	\N	10	t	\N	92	2026-10-19 03:09:00+00	20.290300339647597	85.81786615116489	2026-10-19 12:41:00+00	20.290300339647597	85.81786615116489	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	572
939	2026-10-19 04:00:00+00	testdata.seed	2026-10-19 13:20:00+00	testdata.seed	2026-10-19	f	\N	11	t	\N	80	2026-10-19 04:00:00+00	20.294022456936553	85.82283411871568	2026-10-19 13:20:00+00	20.294022456936553	85.82283411871568	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	560
940	2026-10-19 03:26:00+00	testdata.seed	2026-10-19 12:15:00+00	testdata.seed	2026-10-19	f	\N	12	t	\N	49	2026-10-19 03:26:00+00	20.302805400510078	85.81890063231084	2026-10-19 12:15:00+00	20.302805400510078	85.81890063231084	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	529
941	2026-10-19 03:20:00+00	testdata.seed	2026-10-19 11:32:00+00	testdata.seed	2026-10-19	f	\N	14	t	\N	12	2026-10-19 03:20:00+00	20.30366300532302	85.81996231847158	2026-10-19 11:32:00+00	20.30366300532302	85.81996231847158	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	492
942	2026-10-19 03:16:00+00	testdata.seed	2026-10-19 11:53:00+00	testdata.seed	2026-10-19	f	\N	15	t	\N	37	2026-10-19 03:16:00+00	20.299396038661524	85.83237251352702	2026-10-19 11:53:00+00	20.299396038661524	85.83237251352702	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	517
943	2026-10-19 03:52:00+00	testdata.seed	2026-10-19 12:01:00+00	testdata.seed	2026-10-19	f	\N	16	t	\N	9	2026-10-19 03:52:00+00	20.29841615307644	85.81562047500773	2026-10-19 12:01:00+00	20.29841615307644	85.81562047500773	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	489
944	2026-10-19 03:48:00+00	testdata.seed	2026-10-19 12:27:00+00	testdata.seed	2026-10-19	f	\N	17	t	\N	39	2026-10-19 03:48:00+00	20.305243670547185	85.82441735600963	2026-10-19 12:27:00+00	20.305243670547185	85.82441735600963	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	519
945	2026-10-19 04:05:00+00	testdata.seed	2026-10-19 12:07:00+00	testdata.seed	2026-10-19	f	\N	18	t	\N	2	2026-10-19 04:05:00+00	20.295850516071532	85.82258395731705	2026-10-19 12:07:00+00	20.295850516071532	85.82258395731705	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	482
946	2026-10-20 03:24:00+00	testdata.seed	2026-10-20 12:09:00+00	testdata.seed	2026-10-20	f	\N	9	t	\N	45	2026-10-20 03:24:00+00	20.30329879907321	85.81519142724692	2026-10-20 12:09:00+00	20.30329879907321	85.81519142724692	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	525
947	2026-10-20 03:38:00+00	testdata.seed	2026-10-20 12:08:00+00	testdata.seed	2026-10-20	f	\N	10	t	\N	30	2026-10-20 03:38:00+00	20.28617650181606	85.83165865851502	2026-10-20 12:08:00+00	20.28617650181606	85.83165865851502	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	510
948	2026-10-20 03:52:00+00	testdata.seed	2026-10-20 08:41:00+00	testdata.seed	2026-10-20	f	\N	11	t	\N	0	2026-10-20 03:52:00+00	20.305113037198094	85.82023959550422	2026-10-20 08:41:00+00	20.305113037198094	85.82023959550422	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	289
949	2026-10-20 04:00:00+00	testdata.seed	2026-10-20 12:36:00+00	testdata.seed	2026-10-20	f	\N	14	t	\N	36	2026-10-20 04:00:00+00	20.30287731746941	85.82516312376922	2026-10-20 12:36:00+00	20.30287731746941	85.82516312376922	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	516
950	2026-10-20 03:10:00+00	testdata.seed	2026-10-20 11:03:00+00	testdata.seed	2026-10-20	f	\N	15	t	\N	0	2026-10-20 03:10:00+00	20.29526722694508	85.81986839465979	2026-10-20 11:03:00+00	20.29526722694508	85.81986839465979	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	473
951	2026-10-20 03:19:00+00	testdata.seed	2026-10-20 13:04:00+00	testdata.seed	2026-10-20	f	\N	16	t	\N	105	2026-10-20 03:19:00+00	20.29178583168735	85.81683968481003	2026-10-20 13:04:00+00	20.29178583168735	85.81683968481003	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	585
952	2026-10-20 03:35:00+00	testdata.seed	2026-10-20 11:33:00+00	testdata.seed	2026-10-20	f	\N	18	t	\N	0	2026-10-20 03:35:00+00	20.3020923822853	85.82195752013153	2026-10-20 11:33:00+00	20.3020923822853	85.82195752013153	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	478
953	2026-10-21 03:08:00+00	testdata.seed	2026-10-21 12:08:00+00	testdata.seed	2026-10-21	f	\N	10	t	\N	60	2026-10-21 03:08:00+00	20.300334703456322	85.81846407662275	2026-10-21 12:08:00+00	20.300334703456322	85.81846407662275	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	540
954	2026-10-21 03:14:00+00	testdata.seed	2026-10-21 12:21:00+00	testdata.seed	2026-10-21	f	\N	11	t	\N	67	2026-10-21 03:14:00+00	20.29273235304189	85.82735870593463	2026-10-21 12:21:00+00	20.29273235304189	85.82735870593463	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	547
955	2026-10-21 03:58:00+00	testdata.seed	2026-10-21 11:56:00+00	testdata.seed	2026-10-21	f	\N	12	t	\N	0	2026-10-21 03:58:00+00	20.304480772320787	85.81480798600172	2026-10-21 11:56:00+00	20.304480772320787	85.81480798600172	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	478
956	2026-10-21 03:48:00+00	testdata.seed	2026-10-21 08:16:00+00	testdata.seed	2026-10-21	f	\N	13	t	\N	0	2026-10-21 03:48:00+00	20.30487575028881	85.82067190456075	2026-10-21 08:16:00+00	20.30487575028881	85.82067190456075	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	268
957	2026-10-21 03:18:00+00	testdata.seed	2026-10-21 07:50:00+00	testdata.seed	2026-10-21	f	\N	14	t	\N	0	2026-10-21 03:18:00+00	20.30484650992275	85.82147029139733	2026-10-21 07:50:00+00	20.30484650992275	85.82147029139733	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	272
958	2026-10-21 03:22:00+00	testdata.seed	2026-10-21 12:48:00+00	testdata.seed	2026-10-21	f	\N	15	t	\N	86	2026-10-21 03:22:00+00	20.287481629116783	85.82787144138989	2026-10-21 12:48:00+00	20.287481629116783	85.82787144138989	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	566
959	2026-10-21 03:09:00+00	testdata.seed	2026-10-21 12:48:00+00	testdata.seed	2026-10-21	f	\N	16	t	\N	99	2026-10-21 03:09:00+00	20.29865208292757	85.8306024480815	2026-10-21 12:48:00+00	20.29865208292757	85.8306024480815	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	579
960	2026-10-21 03:13:00+00	testdata.seed	2026-10-21 12:13:00+00	testdata.seed	2026-10-21	f	\N	17	t	\N	60	2026-10-21 03:13:00+00	20.298924473903185	85.82697975942874	2026-10-21 12:13:00+00	20.298924473903185	85.82697975942874	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	540
961	2026-10-21 03:12:00+00	testdata.seed	2026-10-21 11:38:00+00	testdata.seed	2026-10-21	f	\N	18	t	\N	26	2026-10-21 03:12:00+00	20.29781557852682	85.82112350151682	2026-10-21 11:38:00+00	20.29781557852682	85.82112350151682	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	506
962	2026-10-22 03:43:00+00	testdata.seed	2026-10-22 11:55:00+00	testdata.seed	2026-10-22	f	\N	9	t	\N	12	2026-10-22 03:43:00+00	20.29052085809792	85.82702382088159	2026-10-22 11:55:00+00	20.29052085809792	85.82702382088159	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	492
963	2026-10-22 03:53:00+00	testdata.seed	2026-10-22 13:05:00+00	testdata.seed	2026-10-22	f	\N	10	t	\N	72	2026-10-22 03:53:00+00	20.297425313859797	85.82339330410454	2026-10-22 13:05:00+00	20.297425313859797	85.82339330410454	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	552
964	2026-10-22 03:17:00+00	testdata.seed	2026-10-22 12:00:00+00	testdata.seed	2026-10-22	f	\N	11	t	\N	43	2026-10-22 03:17:00+00	20.29659088661767	85.83237781640082	2026-10-22 12:00:00+00	20.29659088661767	85.83237781640082	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	523
965	2026-10-22 03:39:00+00	testdata.seed	2026-10-22 12:28:00+00	testdata.seed	2026-10-22	f	\N	12	t	\N	49	2026-10-22 03:39:00+00	20.29216967229627	85.8325173137365	2026-10-22 12:28:00+00	20.29216967229627	85.8325173137365	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	529
966	2026-10-22 03:47:00+00	testdata.seed	2026-10-22 12:51:00+00	testdata.seed	2026-10-22	f	\N	13	t	\N	64	2026-10-22 03:47:00+00	20.291441716704423	85.82662795846186	2026-10-22 12:51:00+00	20.291441716704423	85.82662795846186	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	544
967	2026-10-22 03:51:00+00	testdata.seed	2026-10-22 12:47:00+00	testdata.seed	2026-10-22	f	\N	15	t	\N	56	2026-10-22 03:51:00+00	20.303101960777308	85.83278747755845	2026-10-22 12:47:00+00	20.303101960777308	85.83278747755845	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	536
968	2026-10-22 03:22:00+00	testdata.seed	2026-10-22 12:48:00+00	testdata.seed	2026-10-22	f	\N	16	t	\N	86	2026-10-22 03:22:00+00	20.292659791889974	85.82516452402953	2026-10-22 12:48:00+00	20.292659791889974	85.82516452402953	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	566
969	2026-10-22 04:00:00+00	testdata.seed	2026-10-22 11:59:00+00	testdata.seed	2026-10-22	f	\N	17	t	\N	0	2026-10-22 04:00:00+00	20.305983987087128	85.83057594951622	2026-10-22 11:59:00+00	20.305983987087128	85.83057594951622	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	479
970	2026-10-22 03:32:00+00	testdata.seed	2026-10-22 11:55:00+00	testdata.seed	2026-10-22	f	\N	18	t	\N	23	2026-10-22 03:32:00+00	20.286679368866235	85.8213840823172	2026-10-22 11:55:00+00	20.286679368866235	85.8213840823172	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	503
971	2026-10-23 03:52:00+00	testdata.seed	2026-10-23 08:33:00+00	testdata.seed	2026-10-23	f	\N	9	t	\N	0	2026-10-23 03:52:00+00	20.30193942120696	85.8149591714457	2026-10-23 08:33:00+00	20.30193942120696	85.8149591714457	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	281
972	2026-10-23 03:41:00+00	testdata.seed	2026-10-23 11:51:00+00	testdata.seed	2026-10-23	f	\N	10	t	\N	10	2026-10-23 03:41:00+00	20.294387993170105	85.8222155889042	2026-10-23 11:51:00+00	20.294387993170105	85.8222155889042	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	490
973	2026-10-23 03:20:00+00	testdata.seed	2026-10-23 12:32:00+00	testdata.seed	2026-10-23	f	\N	11	t	\N	72	2026-10-23 03:20:00+00	20.29224065835723	85.81868119091483	2026-10-23 12:32:00+00	20.29224065835723	85.81868119091483	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	552
974	2026-10-23 03:15:00+00	testdata.seed	2026-10-23 07:42:00+00	testdata.seed	2026-10-23	f	\N	12	t	\N	0	2026-10-23 03:15:00+00	20.290535066684086	85.81506563489017	2026-10-23 07:42:00+00	20.290535066684086	85.81506563489017	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	267
975	2026-10-23 04:02:00+00	testdata.seed	2026-10-23 12:48:00+00	testdata.seed	2026-10-23	f	\N	13	t	\N	46	2026-10-23 04:02:00+00	20.293817607348334	85.82797194967992	2026-10-23 12:48:00+00	20.293817607348334	85.82797194967992	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	526
976	2026-10-23 03:56:00+00	testdata.seed	2026-10-23 13:09:00+00	testdata.seed	2026-10-23	f	\N	14	t	\N	73	2026-10-23 03:56:00+00	20.29744036661272	85.82525210303233	2026-10-23 13:09:00+00	20.29744036661272	85.82525210303233	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	553
977	2026-10-23 03:39:00+00	testdata.seed	2026-10-23 11:38:00+00	testdata.seed	2026-10-23	f	\N	15	t	\N	0	2026-10-23 03:39:00+00	20.296492785285565	85.83102450666838	2026-10-23 11:38:00+00	20.296492785285565	85.83102450666838	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	479
978	2026-10-23 03:34:00+00	testdata.seed	2026-10-23 12:47:00+00	testdata.seed	2026-10-23	f	\N	16	t	\N	73	2026-10-23 03:34:00+00	20.305845029606115	85.81955721554844	2026-10-23 12:47:00+00	20.305845029606115	85.81955721554844	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	553
979	2026-10-23 03:59:00+00	testdata.seed	2026-10-23 13:07:00+00	testdata.seed	2026-10-23	f	\N	17	t	\N	68	2026-10-23 03:59:00+00	20.298791754149498	85.8229645497715	2026-10-23 13:07:00+00	20.298791754149498	85.8229645497715	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	548
980	2026-10-23 03:39:00+00	testdata.seed	2026-10-23 11:53:00+00	testdata.seed	2026-10-23	f	\N	18	t	\N	14	2026-10-23 03:39:00+00	20.302507229689265	85.82821711356277	2026-10-23 11:53:00+00	20.302507229689265	85.82821711356277	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	494
981	2026-10-24 03:40:00+00	testdata.seed	2026-10-24 13:03:00+00	testdata.seed	2026-10-24	f	\N	9	t	\N	83	2026-10-24 03:40:00+00	20.294163143787948	85.8296950726078	2026-10-24 13:03:00+00	20.294163143787948	85.8296950726078	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	563
982	2026-10-24 04:02:00+00	testdata.seed	2026-10-24 13:50:00+00	testdata.seed	2026-10-24	f	\N	10	t	\N	108	2026-10-24 04:02:00+00	20.301361676363634	85.82214580584143	2026-10-24 13:50:00+00	20.301361676363634	85.82214580584143	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	588
983	2026-10-24 04:08:00+00	testdata.seed	2026-10-24 12:16:00+00	testdata.seed	2026-10-24	f	\N	11	t	\N	8	2026-10-24 04:08:00+00	20.305327056606096	85.8200868139412	2026-10-24 12:16:00+00	20.305327056606096	85.8200868139412	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	488
984	2026-10-24 03:42:00+00	testdata.seed	2026-10-24 11:41:00+00	testdata.seed	2026-10-24	f	\N	12	t	\N	0	2026-10-24 03:42:00+00	20.289510625884926	85.81743268754981	2026-10-24 11:41:00+00	20.289510625884926	85.81743268754981	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	479
985	2026-10-24 03:06:00+00	testdata.seed	2026-10-24 11:19:00+00	testdata.seed	2026-10-24	f	\N	13	t	\N	13	2026-10-24 03:06:00+00	20.29610094008975	85.81986727868734	2026-10-24 11:19:00+00	20.29610094008975	85.81986727868734	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	493
986	2026-10-24 03:47:00+00	testdata.seed	2026-10-24 13:22:00+00	testdata.seed	2026-10-24	f	\N	14	t	\N	95	2026-10-24 03:47:00+00	20.297160537699177	85.83067277371245	2026-10-24 13:22:00+00	20.297160537699177	85.83067277371245	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	575
987	2026-10-24 04:04:00+00	testdata.seed	2026-10-24 13:31:00+00	testdata.seed	2026-10-24	f	\N	15	t	\N	87	2026-10-24 04:04:00+00	20.298400284028624	85.82803379703223	2026-10-24 13:31:00+00	20.298400284028624	85.82803379703223	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	567
988	2026-10-24 04:07:00+00	testdata.seed	2026-10-24 12:45:00+00	testdata.seed	2026-10-24	f	\N	16	t	\N	38	2026-10-24 04:07:00+00	20.29643738635675	85.8243728922772	2026-10-24 12:45:00+00	20.29643738635675	85.8243728922772	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	518
989	2026-10-24 03:56:00+00	testdata.seed	2026-10-24 13:24:00+00	testdata.seed	2026-10-24	f	\N	17	t	\N	88	2026-10-24 03:56:00+00	20.2994332954526	85.82429913854509	2026-10-24 13:24:00+00	20.2994332954526	85.82429913854509	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	568
990	2026-10-24 03:49:00+00	testdata.seed	2026-10-24 12:19:00+00	testdata.seed	2026-10-24	f	\N	18	t	\N	30	2026-10-24 03:49:00+00	20.295905328747462	85.82272669288947	2026-10-24 12:19:00+00	20.295905328747462	85.82272669288947	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	510
991	2026-10-26 03:42:00+00	testdata.seed	2026-10-26 12:54:00+00	testdata.seed	2026-10-26	f	\N	10	t	\N	72	2026-10-26 03:42:00+00	20.296684592400634	85.832737928576	2026-10-26 12:54:00+00	20.296684592400634	85.832737928576	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	552
992	2026-10-26 03:57:00+00	testdata.seed	2026-10-26 12:49:00+00	testdata.seed	2026-10-26	f	\N	12	t	\N	52	2026-10-26 03:57:00+00	20.287276761767373	85.82542413927965	2026-10-26 12:49:00+00	20.287276761767373	85.82542413927965	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	532
993	2026-10-26 03:48:00+00	testdata.seed	2026-10-26 12:02:00+00	testdata.seed	2026-10-26	f	\N	13	t	\N	14	2026-10-26 03:48:00+00	20.287492570047345	85.83235323637534	2026-10-26 12:02:00+00	20.287492570047345	85.83235323637534	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	494
994	2026-10-26 03:43:00+00	testdata.seed	2026-10-26 13:25:00+00	testdata.seed	2026-10-26	f	\N	14	t	\N	102	2026-10-26 03:43:00+00	20.29647318072548	85.81585046355264	2026-10-26 13:25:00+00	20.29647318072548	85.81585046355264	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	582
995	2026-10-26 03:30:00+00	testdata.seed	2026-10-26 12:12:00+00	testdata.seed	2026-10-26	f	\N	15	t	\N	42	2026-10-26 03:30:00+00	20.29876761038876	85.8153414798708	2026-10-26 12:12:00+00	20.29876761038876	85.8153414798708	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	522
996	2026-10-26 03:06:00+00	testdata.seed	2026-10-26 11:05:00+00	testdata.seed	2026-10-26	f	\N	16	t	\N	0	2026-10-26 03:06:00+00	20.297435795683587	85.82335931807322	2026-10-26 11:05:00+00	20.297435795683587	85.82335931807322	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	479
997	2026-10-26 03:11:00+00	testdata.seed	2026-10-26 11:27:00+00	testdata.seed	2026-10-26	f	\N	17	t	\N	16	2026-10-26 03:11:00+00	20.301438909674683	85.82362618150424	2026-10-26 11:27:00+00	20.301438909674683	85.82362618150424	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	496
998	2026-10-27 04:05:00+00	testdata.seed	2026-10-27 13:39:00+00	testdata.seed	2026-10-27	f	\N	9	t	\N	94	2026-10-27 04:05:00+00	20.295932907537658	85.82463359352599	2026-10-27 13:39:00+00	20.295932907537658	85.82463359352599	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	574
999	2026-10-27 03:48:00+00	testdata.seed	2026-10-27 13:06:00+00	testdata.seed	2026-10-27	f	\N	10	t	\N	78	2026-10-27 03:48:00+00	20.292140497474765	85.82400035103959	2026-10-27 13:06:00+00	20.292140497474765	85.82400035103959	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	558
1000	2026-10-27 03:19:00+00	testdata.seed	2026-10-27 07:53:00+00	testdata.seed	2026-10-27	f	\N	11	t	\N	0	2026-10-27 03:19:00+00	20.297748289843447	85.82601921885895	2026-10-27 07:53:00+00	20.297748289843447	85.82601921885895	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	274
1001	2026-10-27 03:32:00+00	testdata.seed	2026-10-27 12:56:00+00	testdata.seed	2026-10-27	f	\N	12	t	\N	84	2026-10-27 03:32:00+00	20.30080871090873	85.82511682212218	2026-10-27 12:56:00+00	20.30080871090873	85.82511682212218	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	564
1002	2026-10-27 03:16:00+00	testdata.seed	2026-10-27 12:07:00+00	testdata.seed	2026-10-27	f	\N	13	t	\N	51	2026-10-27 03:16:00+00	20.303543905161877	85.8201106448642	2026-10-27 12:07:00+00	20.303543905161877	85.8201106448642	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	531
1003	2026-10-27 03:40:00+00	testdata.seed	2026-10-27 11:57:00+00	testdata.seed	2026-10-27	f	\N	14	t	\N	17	2026-10-27 03:40:00+00	20.29249042777713	85.81688738434293	2026-10-27 11:57:00+00	20.29249042777713	85.81688738434293	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	497
1004	2026-10-27 03:31:00+00	testdata.seed	2026-10-27 12:24:00+00	testdata.seed	2026-10-27	f	\N	15	t	\N	53	2026-10-27 03:31:00+00	20.29879752584612	85.82356025233702	2026-10-27 12:24:00+00	20.29879752584612	85.82356025233702	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	533
1005	2026-10-27 04:06:00+00	testdata.seed	2026-10-27 13:34:00+00	testdata.seed	2026-10-27	f	\N	16	t	\N	88	2026-10-27 04:06:00+00	20.302129380975117	85.82843698587826	2026-10-27 13:34:00+00	20.302129380975117	85.82843698587826	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	568
1006	2026-10-27 03:14:00+00	testdata.seed	2026-10-27 11:43:00+00	testdata.seed	2026-10-27	f	\N	17	t	\N	29	2026-10-27 03:14:00+00	20.305544833914556	85.81840805127297	2026-10-27 11:43:00+00	20.305544833914556	85.81840805127297	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	509
1007	2026-10-27 03:26:00+00	testdata.seed	2026-10-27 12:52:00+00	testdata.seed	2026-10-27	f	\N	18	t	\N	86	2026-10-27 03:26:00+00	20.29150793662821	85.81721803736473	2026-10-27 12:52:00+00	20.29150793662821	85.81721803736473	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	566
1008	2026-10-28 04:07:00+00	testdata.seed	2026-10-28 12:58:00+00	testdata.seed	2026-10-28	f	\N	9	t	\N	51	2026-10-28 04:07:00+00	20.28839884329831	85.81797215439802	2026-10-28 12:58:00+00	20.28839884329831	85.81797215439802	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	531
1009	2026-10-28 03:37:00+00	testdata.seed	2026-10-28 13:18:00+00	testdata.seed	2026-10-28	f	\N	10	t	\N	101	2026-10-28 03:37:00+00	20.303390844737603	85.81477308677074	2026-10-28 13:18:00+00	20.303390844737603	85.81477308677074	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	581
1010	2026-10-28 03:10:00+00	testdata.seed	2026-10-28 12:13:00+00	testdata.seed	2026-10-28	f	\N	11	t	\N	63	2026-10-28 03:10:00+00	20.30168592429993	85.82007519453362	2026-10-28 12:13:00+00	20.30168592429993	85.82007519453362	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	543
1011	2026-10-28 03:44:00+00	testdata.seed	2026-10-28 13:33:00+00	testdata.seed	2026-10-28	f	\N	12	t	\N	109	2026-10-28 03:44:00+00	20.303829526732482	85.81860748568624	2026-10-28 13:33:00+00	20.303829526732482	85.81860748568624	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	589
1012	2026-10-28 03:43:00+00	testdata.seed	2026-10-28 13:19:00+00	testdata.seed	2026-10-28	f	\N	13	t	\N	96	2026-10-28 03:43:00+00	20.290333624070414	85.8212357147599	2026-10-28 13:19:00+00	20.290333624070414	85.8212357147599	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	576
1013	2026-10-28 04:10:00+00	testdata.seed	2026-10-28 08:33:00+00	testdata.seed	2026-10-28	f	\N	14	t	\N	0	2026-10-28 04:10:00+00	20.304479952387442	85.8165249598678	2026-10-28 08:33:00+00	20.304479952387442	85.8165249598678	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	263
1014	2026-10-28 03:47:00+00	testdata.seed	2026-10-28 13:19:00+00	testdata.seed	2026-10-28	f	\N	15	t	\N	92	2026-10-28 03:47:00+00	20.29559143995083	85.83193923511409	2026-10-28 13:19:00+00	20.29559143995083	85.83193923511409	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	572
1015	2026-10-28 03:14:00+00	testdata.seed	2026-10-28 12:44:00+00	testdata.seed	2026-10-28	f	\N	16	t	\N	90	2026-10-28 03:14:00+00	20.30174956058953	85.83335108165991	2026-10-28 12:44:00+00	20.30174956058953	85.83335108165991	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	570
1016	2026-10-28 03:26:00+00	testdata.seed	2026-10-28 13:04:00+00	testdata.seed	2026-10-28	f	\N	17	t	\N	98	2026-10-28 03:26:00+00	20.299109349476005	85.8159922489192	2026-10-28 13:04:00+00	20.299109349476005	85.8159922489192	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	578
1017	2026-10-28 03:24:00+00	testdata.seed	2026-10-28 11:17:00+00	testdata.seed	2026-10-28	f	\N	18	t	\N	0	2026-10-28 03:24:00+00	20.30222610589276	85.82868933261902	2026-10-28 11:17:00+00	20.30222610589276	85.82868933261902	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	473
1018	2026-10-29 03:55:00+00	testdata.seed	2026-10-29 12:32:00+00	testdata.seed	2026-10-29	f	\N	9	t	\N	37	2026-10-29 03:55:00+00	20.303889781401956	85.81606275344222	2026-10-29 12:32:00+00	20.303889781401956	85.81606275344222	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	517
1019	2026-10-29 03:54:00+00	testdata.seed	2026-10-29 12:07:00+00	testdata.seed	2026-10-29	f	\N	10	t	\N	13	2026-10-29 03:54:00+00	20.293971560887215	85.83088751337291	2026-10-29 12:07:00+00	20.293971560887215	85.83088751337291	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	493
1020	2026-10-29 03:48:00+00	testdata.seed	2026-10-29 12:47:00+00	testdata.seed	2026-10-29	f	\N	11	t	\N	59	2026-10-29 03:48:00+00	20.290806055575388	85.83247508566538	2026-10-29 12:47:00+00	20.290806055575388	85.83247508566538	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	539
1021	2026-10-29 03:12:00+00	testdata.seed	2026-10-29 11:24:00+00	testdata.seed	2026-10-29	f	\N	12	t	\N	12	2026-10-29 03:12:00+00	20.295548046804882	85.81599012879259	2026-10-29 11:24:00+00	20.295548046804882	85.81599012879259	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	492
1022	2026-10-29 03:51:00+00	testdata.seed	2026-10-29 11:59:00+00	testdata.seed	2026-10-29	f	\N	13	t	\N	8	2026-10-29 03:51:00+00	20.29688245741749	85.82999964508383	2026-10-29 11:59:00+00	20.29688245741749	85.82999964508383	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	488
1023	2026-10-29 03:44:00+00	testdata.seed	2026-10-29 12:28:00+00	testdata.seed	2026-10-29	f	\N	14	t	\N	44	2026-10-29 03:44:00+00	20.286493299955648	85.82141567213733	2026-10-29 12:28:00+00	20.286493299955648	85.82141567213733	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	524
1024	2026-10-29 04:10:00+00	testdata.seed	2026-10-29 12:28:00+00	testdata.seed	2026-10-29	f	\N	15	t	\N	18	2026-10-29 04:10:00+00	20.287120060184247	85.83406915584872	2026-10-29 12:28:00+00	20.287120060184247	85.83406915584872	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	498
1025	2026-10-29 04:02:00+00	testdata.seed	2026-10-29 12:00:00+00	testdata.seed	2026-10-29	f	\N	16	t	\N	0	2026-10-29 04:02:00+00	20.292342416474764	85.82219845401148	2026-10-29 12:00:00+00	20.292342416474764	85.82219845401148	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	478
1026	2026-10-29 03:47:00+00	testdata.seed	2026-10-29 12:34:00+00	testdata.seed	2026-10-29	f	\N	17	t	\N	47	2026-10-29 03:47:00+00	20.30141879606524	85.82854018017196	2026-10-29 12:34:00+00	20.30141879606524	85.82854018017196	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	527
1027	2026-10-29 03:39:00+00	testdata.seed	2026-10-29 12:35:00+00	testdata.seed	2026-10-29	f	\N	18	t	\N	56	2026-10-29 03:39:00+00	20.296825545215988	85.83323153436645	2026-10-29 12:35:00+00	20.296825545215988	85.83323153436645	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	536
1028	2026-10-30 03:24:00+00	testdata.seed	2026-10-30 12:05:00+00	testdata.seed	2026-10-30	f	\N	10	t	\N	41	2026-10-30 03:24:00+00	20.300454498735515	85.81961863121587	2026-10-30 12:05:00+00	20.300454498735515	85.81961863121587	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	521
1029	2026-10-30 03:26:00+00	testdata.seed	2026-10-30 11:44:00+00	testdata.seed	2026-10-30	f	\N	11	t	\N	18	2026-10-30 03:26:00+00	20.290817443064242	85.83056031317524	2026-10-30 11:44:00+00	20.290817443064242	85.83056031317524	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	498
1030	2026-10-30 03:48:00+00	testdata.seed	2026-10-30 13:26:00+00	testdata.seed	2026-10-30	f	\N	12	t	\N	98	2026-10-30 03:48:00+00	20.302304165159494	85.82885648348673	2026-10-30 13:26:00+00	20.302304165159494	85.82885648348673	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	578
1031	2026-10-30 03:21:00+00	testdata.seed	2026-10-30 11:29:00+00	testdata.seed	2026-10-30	f	\N	14	t	\N	8	2026-10-30 03:21:00+00	20.30229925475734	85.82189329700545	2026-10-30 11:29:00+00	20.30229925475734	85.82189329700545	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	488
1032	2026-10-30 03:47:00+00	testdata.seed	2026-10-30 12:16:00+00	testdata.seed	2026-10-30	f	\N	15	t	\N	29	2026-10-30 03:47:00+00	20.297287141662117	85.81926716545136	2026-10-30 12:16:00+00	20.297287141662117	85.81926716545136	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	509
1033	2026-10-30 04:08:00+00	testdata.seed	2026-10-30 12:32:00+00	testdata.seed	2026-10-30	f	\N	16	t	\N	24	2026-10-30 04:08:00+00	20.292262349680254	85.82149914888736	2026-10-30 12:32:00+00	20.292262349680254	85.82149914888736	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	504
1034	2026-10-30 03:45:00+00	testdata.seed	2026-10-30 13:30:00+00	testdata.seed	2026-10-30	f	\N	17	t	\N	105	2026-10-30 03:45:00+00	20.30481765923572	85.82909040431281	2026-10-30 13:30:00+00	20.30481765923572	85.82909040431281	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	585
1035	2026-10-30 03:29:00+00	testdata.seed	2026-10-30 12:53:00+00	testdata.seed	2026-10-30	f	\N	18	t	\N	84	2026-10-30 03:29:00+00	20.29827459899997	85.81781678682516	2026-10-30 12:53:00+00	20.29827459899997	85.81781678682516	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	564
1036	2026-10-31 03:16:00+00	testdata.seed	2026-10-31 12:05:00+00	testdata.seed	2026-10-31	f	\N	9	t	\N	49	2026-10-31 03:16:00+00	20.28700779330707	85.82932435929682	2026-10-31 12:05:00+00	20.28700779330707	85.82932435929682	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	529
1037	2026-10-31 03:16:00+00	testdata.seed	2026-10-31 12:26:00+00	testdata.seed	2026-10-31	f	\N	10	t	\N	70	2026-10-31 03:16:00+00	20.289912523587113	85.82561465192485	2026-10-31 12:26:00+00	20.289912523587113	85.82561465192485	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	550
1038	2026-10-31 03:36:00+00	testdata.seed	2026-10-31 12:23:00+00	testdata.seed	2026-10-31	f	\N	11	t	\N	47	2026-10-31 03:36:00+00	20.29338648187863	85.8317180850673	2026-10-31 12:23:00+00	20.29338648187863	85.8317180850673	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	527
1039	2026-10-31 03:05:00+00	testdata.seed	2026-10-31 11:35:00+00	testdata.seed	2026-10-31	f	\N	12	t	\N	30	2026-10-31 03:05:00+00	20.295981541061668	85.82973723325239	2026-10-31 11:35:00+00	20.295981541061668	85.82973723325239	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	510
1040	2026-10-31 03:19:00+00	testdata.seed	2026-10-31 12:36:00+00	testdata.seed	2026-10-31	f	\N	14	t	\N	77	2026-10-31 03:19:00+00	20.302187330377944	85.82559065416719	2026-10-31 12:36:00+00	20.302187330377944	85.82559065416719	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	557
1041	2026-10-31 04:05:00+00	testdata.seed	2026-10-31 12:46:00+00	testdata.seed	2026-10-31	f	\N	15	t	\N	41	2026-10-31 04:05:00+00	20.288380679366792	85.82133192197061	2026-10-31 12:46:00+00	20.288380679366792	85.82133192197061	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	521
1042	2026-10-31 03:28:00+00	testdata.seed	2026-10-31 13:00:00+00	testdata.seed	2026-10-31	f	\N	16	t	\N	92	2026-10-31 03:28:00+00	20.292957896815704	85.82102025069163	2026-10-31 13:00:00+00	20.292957896815704	85.82102025069163	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	572
1043	2026-10-31 03:09:00+00	testdata.seed	2026-10-31 12:32:00+00	testdata.seed	2026-10-31	f	\N	17	t	\N	83	2026-10-31 03:09:00+00	20.300865186826996	85.8183438621203	2026-10-31 12:32:00+00	20.300865186826996	85.8183438621203	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	563
1044	2026-10-31 03:11:00+00	testdata.seed	2026-10-31 12:09:00+00	testdata.seed	2026-10-31	f	\N	18	t	\N	58	2026-10-31 03:11:00+00	20.29378171235345	85.8176325890789	2026-10-31 12:09:00+00	20.29378171235345	85.8176325890789	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	538
1045	2026-11-02 03:21:00+00	testdata.seed	2026-11-02 12:04:00+00	testdata.seed	2026-11-02	f	\N	9	t	\N	43	2026-11-02 03:21:00+00	20.291575797030372	85.82005479710209	2026-11-02 12:04:00+00	20.291575797030372	85.82005479710209	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	523
1046	2026-11-02 03:42:00+00	testdata.seed	2026-11-02 12:00:00+00	testdata.seed	2026-11-02	f	\N	10	t	\N	18	2026-11-02 03:42:00+00	20.294524141799677	85.82553005152552	2026-11-02 12:00:00+00	20.294524141799677	85.82553005152552	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	498
1047	2026-11-02 03:10:00+00	testdata.seed	2026-11-02 11:37:00+00	testdata.seed	2026-11-02	f	\N	13	t	\N	27	2026-11-02 03:10:00+00	20.299972203333986	85.81655056764033	2026-11-02 11:37:00+00	20.299972203333986	85.81655056764033	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	507
1048	2026-11-02 03:16:00+00	testdata.seed	2026-11-02 11:41:00+00	testdata.seed	2026-11-02	f	\N	14	t	\N	25	2026-11-02 03:16:00+00	20.299813915300337	85.81722415744782	2026-11-02 11:41:00+00	20.299813915300337	85.81722415744782	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	505
1049	2026-11-02 03:18:00+00	testdata.seed	2026-11-02 11:49:00+00	testdata.seed	2026-11-02	f	\N	15	t	\N	31	2026-11-02 03:18:00+00	20.289102939208565	85.81601587983909	2026-11-02 11:49:00+00	20.289102939208565	85.81601587983909	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	511
1050	2026-11-02 03:48:00+00	testdata.seed	2026-11-02 12:39:00+00	testdata.seed	2026-11-02	f	\N	16	t	\N	51	2026-11-02 03:48:00+00	20.294078246576653	85.82931565427684	2026-11-02 12:39:00+00	20.294078246576653	85.82931565427684	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	531
1051	2026-11-02 03:24:00+00	testdata.seed	2026-11-02 12:06:00+00	testdata.seed	2026-11-02	f	\N	17	t	\N	42	2026-11-02 03:24:00+00	20.286521224886705	85.82574185035779	2026-11-02 12:06:00+00	20.286521224886705	85.82574185035779	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	522
1052	2026-11-02 03:16:00+00	testdata.seed	2026-11-02 12:13:00+00	testdata.seed	2026-11-02	f	\N	18	t	\N	57	2026-11-02 03:16:00+00	20.304803417257713	85.82931198912075	2026-11-02 12:13:00+00	20.304803417257713	85.82931198912075	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	537
1053	2026-11-03 03:29:00+00	testdata.seed	2026-11-03 12:25:00+00	testdata.seed	2026-11-03	f	\N	9	t	\N	56	2026-11-03 03:29:00+00	20.290485013553315	85.81765292098936	2026-11-03 12:25:00+00	20.290485013553315	85.81765292098936	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	536
1054	2026-11-03 03:08:00+00	testdata.seed	2026-11-03 12:58:00+00	testdata.seed	2026-11-03	f	\N	10	t	\N	110	2026-11-03 03:08:00+00	20.295037536101887	85.81524329161687	2026-11-03 12:58:00+00	20.295037536101887	85.81524329161687	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	590
1055	2026-11-03 03:16:00+00	testdata.seed	2026-11-03 07:54:00+00	testdata.seed	2026-11-03	f	\N	11	t	\N	0	2026-11-03 03:16:00+00	20.292953028759193	85.81507250230618	2026-11-03 07:54:00+00	20.292953028759193	85.81507250230618	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	278
1056	2026-11-03 03:54:00+00	testdata.seed	2026-11-03 11:50:00+00	testdata.seed	2026-11-03	f	\N	13	t	\N	0	2026-11-03 03:54:00+00	20.288484899913485	85.82641165452873	2026-11-03 11:50:00+00	20.288484899913485	85.82641165452873	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	476
1057	2026-11-03 03:54:00+00	testdata.seed	2026-11-03 12:22:00+00	testdata.seed	2026-11-03	f	\N	14	t	\N	28	2026-11-03 03:54:00+00	20.304203477547787	85.83304113406673	2026-11-03 12:22:00+00	20.304203477547787	85.83304113406673	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	508
1058	2026-11-03 04:10:00+00	testdata.seed	2026-11-03 12:30:00+00	testdata.seed	2026-11-03	f	\N	15	t	\N	20	2026-11-03 04:10:00+00	20.29608493707643	85.82458520894957	2026-11-03 12:30:00+00	20.29608493707643	85.82458520894957	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	500
1059	2026-11-03 03:20:00+00	testdata.seed	2026-11-03 12:09:00+00	testdata.seed	2026-11-03	f	\N	16	t	\N	49	2026-11-03 03:20:00+00	20.300823252721763	85.82865291300892	2026-11-03 12:09:00+00	20.300823252721763	85.82865291300892	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	529
1060	2026-11-03 03:29:00+00	testdata.seed	2026-11-03 13:15:00+00	testdata.seed	2026-11-03	f	\N	17	t	\N	106	2026-11-03 03:29:00+00	20.291882368761627	85.8170074957596	2026-11-03 13:15:00+00	20.291882368761627	85.8170074957596	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	586
1061	2026-11-03 03:58:00+00	testdata.seed	2026-11-03 13:17:00+00	testdata.seed	2026-11-03	f	\N	18	t	\N	79	2026-11-03 03:58:00+00	20.293676665586716	85.81811215806542	2026-11-03 13:17:00+00	20.293676665586716	85.81811215806542	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	559
1062	2026-11-04 03:36:00+00	testdata.seed	2026-11-04 13:25:00+00	testdata.seed	2026-11-04	f	\N	9	t	\N	109	2026-11-04 03:36:00+00	20.294875056799377	85.81983380221506	2026-11-04 13:25:00+00	20.294875056799377	85.81983380221506	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	589
1063	2026-11-04 03:17:00+00	testdata.seed	2026-11-04 11:49:00+00	testdata.seed	2026-11-04	f	\N	10	t	\N	32	2026-11-04 03:17:00+00	20.30592653800877	85.82435061667503	2026-11-04 11:49:00+00	20.30592653800877	85.82435061667503	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	512
1064	2026-11-04 03:32:00+00	testdata.seed	2026-11-04 12:43:00+00	testdata.seed	2026-11-04	f	\N	11	t	\N	71	2026-11-04 03:32:00+00	20.289855586513664	85.82016325213954	2026-11-04 12:43:00+00	20.289855586513664	85.82016325213954	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	551
1065	2026-11-04 03:34:00+00	testdata.seed	2026-11-04 12:18:00+00	testdata.seed	2026-11-04	f	\N	13	t	\N	44	2026-11-04 03:34:00+00	20.305185500041986	85.82228334851352	2026-11-04 12:18:00+00	20.305185500041986	85.82228334851352	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	524
1066	2026-11-04 03:06:00+00	testdata.seed	2026-11-04 12:40:00+00	testdata.seed	2026-11-04	f	\N	14	t	\N	94	2026-11-04 03:06:00+00	20.30172951420325	85.81963896605289	2026-11-04 12:40:00+00	20.30172951420325	85.81963896605289	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	574
1067	2026-11-04 03:16:00+00	testdata.seed	2026-11-04 07:33:00+00	testdata.seed	2026-11-04	f	\N	15	t	\N	0	2026-11-04 03:16:00+00	20.302688679180466	85.8308790493945	2026-11-04 07:33:00+00	20.302688679180466	85.8308790493945	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	257
1068	2026-11-04 03:17:00+00	testdata.seed	2026-11-04 12:07:00+00	testdata.seed	2026-11-04	f	\N	16	t	\N	50	2026-11-04 03:17:00+00	20.296811963651155	85.83256632877175	2026-11-04 12:07:00+00	20.296811963651155	85.83256632877175	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	530
1069	2026-11-04 03:05:00+00	testdata.seed	2026-11-04 12:20:00+00	testdata.seed	2026-11-04	f	\N	17	t	\N	75	2026-11-04 03:05:00+00	20.30097334816205	85.82730756046026	2026-11-04 12:20:00+00	20.30097334816205	85.82730756046026	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	555
1070	2026-11-04 03:52:00+00	testdata.seed	2026-11-04 12:09:00+00	testdata.seed	2026-11-04	f	\N	18	t	\N	17	2026-11-04 03:52:00+00	20.289709478489044	85.82280191815899	2026-11-04 12:09:00+00	20.289709478489044	85.82280191815899	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	497
1071	2026-11-05 03:07:00+00	testdata.seed	2026-11-05 11:56:00+00	testdata.seed	2026-11-05	f	\N	9	t	\N	49	2026-11-05 03:07:00+00	20.296140510402243	85.82962095902671	2026-11-05 11:56:00+00	20.296140510402243	85.82962095902671	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	529
1072	2026-11-05 03:30:00+00	testdata.seed	2026-11-05 13:04:00+00	testdata.seed	2026-11-05	f	\N	10	t	\N	94	2026-11-05 03:30:00+00	20.299012146112076	85.81618301529501	2026-11-05 13:04:00+00	20.299012146112076	85.81618301529501	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	574
1073	2026-11-05 04:06:00+00	testdata.seed	2026-11-05 12:40:00+00	testdata.seed	2026-11-05	f	\N	11	t	\N	34	2026-11-05 04:06:00+00	20.287896079099088	85.81824219102948	2026-11-05 12:40:00+00	20.287896079099088	85.81824219102948	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	514
1074	2026-11-05 04:08:00+00	testdata.seed	2026-11-05 13:25:00+00	testdata.seed	2026-11-05	f	\N	12	t	\N	77	2026-11-05 04:08:00+00	20.28927991947739	85.82149631208613	2026-11-05 13:25:00+00	20.28927991947739	85.82149631208613	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	557
1075	2026-11-05 03:59:00+00	testdata.seed	2026-11-05 12:30:00+00	testdata.seed	2026-11-05	f	\N	13	t	\N	31	2026-11-05 03:59:00+00	20.288327438455777	85.82070037224182	2026-11-05 12:30:00+00	20.288327438455777	85.82070037224182	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	511
1076	2026-11-05 03:58:00+00	testdata.seed	2026-11-05 13:35:00+00	testdata.seed	2026-11-05	f	\N	14	t	\N	97	2026-11-05 03:58:00+00	20.286907310946546	85.83340128598886	2026-11-05 13:35:00+00	20.286907310946546	85.83340128598886	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	577
1077	2026-11-05 03:27:00+00	testdata.seed	2026-11-05 12:06:00+00	testdata.seed	2026-11-05	f	\N	15	t	\N	39	2026-11-05 03:27:00+00	20.293892870245607	85.81821286741537	2026-11-05 12:06:00+00	20.293892870245607	85.81821286741537	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	519
1078	2026-11-05 03:31:00+00	testdata.seed	2026-11-05 12:14:00+00	testdata.seed	2026-11-05	f	\N	16	t	\N	43	2026-11-05 03:31:00+00	20.29503474529036	85.82303687858465	2026-11-05 12:14:00+00	20.29503474529036	85.82303687858465	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	523
1079	2026-11-05 04:06:00+00	testdata.seed	2026-11-05 12:05:00+00	testdata.seed	2026-11-05	f	\N	17	t	\N	0	2026-11-05 04:06:00+00	20.30505827328827	85.82637034855136	2026-11-05 12:05:00+00	20.30505827328827	85.82637034855136	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	479
1080	2026-11-05 03:30:00+00	testdata.seed	2026-11-05 11:29:00+00	testdata.seed	2026-11-05	f	\N	18	t	\N	0	2026-11-05 03:30:00+00	20.29468531523828	85.82542154690141	2026-11-05 11:29:00+00	20.29468531523828	85.82542154690141	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	479
1081	2026-11-06 04:10:00+00	testdata.seed	2026-11-06 13:26:00+00	testdata.seed	2026-11-06	f	\N	9	t	\N	76	2026-11-06 04:10:00+00	20.29167901129025	85.8330728551494	2026-11-06 13:26:00+00	20.29167901129025	85.8330728551494	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	556
1082	2026-11-06 03:31:00+00	testdata.seed	2026-11-06 13:04:00+00	testdata.seed	2026-11-06	f	\N	10	t	\N	93	2026-11-06 03:31:00+00	20.301007912453112	85.83001924056869	2026-11-06 13:04:00+00	20.301007912453112	85.83001924056869	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	573
1083	2026-11-06 04:04:00+00	testdata.seed	2026-11-06 12:31:00+00	testdata.seed	2026-11-06	f	\N	11	t	\N	27	2026-11-06 04:04:00+00	20.298317891570225	85.83215818911206	2026-11-06 12:31:00+00	20.298317891570225	85.83215818911206	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	507
1084	2026-11-06 03:50:00+00	testdata.seed	2026-11-06 13:14:00+00	testdata.seed	2026-11-06	f	\N	12	t	\N	84	2026-11-06 03:50:00+00	20.29893584887151	85.81470975039079	2026-11-06 13:14:00+00	20.29893584887151	85.81470975039079	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	564
1085	2026-11-06 03:19:00+00	testdata.seed	2026-11-06 12:48:00+00	testdata.seed	2026-11-06	f	\N	13	t	\N	89	2026-11-06 03:19:00+00	20.29712303181749	85.8273957117867	2026-11-06 12:48:00+00	20.29712303181749	85.8273957117867	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	569
1086	2026-11-06 03:08:00+00	testdata.seed	2026-11-06 12:01:00+00	testdata.seed	2026-11-06	f	\N	14	t	\N	53	2026-11-06 03:08:00+00	20.30228632637713	85.8177108966129	2026-11-06 12:01:00+00	20.30228632637713	85.8177108966129	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	533
1087	2026-11-06 03:49:00+00	testdata.seed	2026-11-06 13:39:00+00	testdata.seed	2026-11-06	f	\N	15	t	\N	110	2026-11-06 03:49:00+00	20.293270499260682	85.81521604122277	2026-11-06 13:39:00+00	20.293270499260682	85.81521604122277	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	590
1088	2026-11-06 04:08:00+00	testdata.seed	2026-11-06 13:51:00+00	testdata.seed	2026-11-06	f	\N	16	t	\N	103	2026-11-06 04:08:00+00	20.303416564508087	85.82044484180429	2026-11-06 13:51:00+00	20.303416564508087	85.82044484180429	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	583
1089	2026-11-06 03:49:00+00	testdata.seed	2026-11-06 12:00:00+00	testdata.seed	2026-11-06	f	\N	17	t	\N	11	2026-11-06 03:49:00+00	20.28809271896021	85.82297483471733	2026-11-06 12:00:00+00	20.28809271896021	85.82297483471733	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	491
1090	2026-11-06 03:36:00+00	testdata.seed	2026-11-06 12:34:00+00	testdata.seed	2026-11-06	f	\N	18	t	\N	58	2026-11-06 03:36:00+00	20.30425213194831	85.82077992707721	2026-11-06 12:34:00+00	20.30425213194831	85.82077992707721	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	538
1091	2026-11-07 03:10:00+00	testdata.seed	2026-11-07 11:37:00+00	testdata.seed	2026-11-07	f	\N	9	t	\N	27	2026-11-07 03:10:00+00	20.295522857321426	85.82506264397377	2026-11-07 11:37:00+00	20.295522857321426	85.82506264397377	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	507
1092	2026-11-07 03:57:00+00	testdata.seed	2026-11-07 13:32:00+00	testdata.seed	2026-11-07	f	\N	10	t	\N	95	2026-11-07 03:57:00+00	20.287826349104144	85.81919930447351	2026-11-07 13:32:00+00	20.287826349104144	85.81919930447351	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	575
1093	2026-11-07 03:37:00+00	testdata.seed	2026-11-07 13:04:00+00	testdata.seed	2026-11-07	f	\N	11	t	\N	87	2026-11-07 03:37:00+00	20.29805663164085	85.82599981729507	2026-11-07 13:04:00+00	20.29805663164085	85.82599981729507	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	567
1094	2026-11-07 03:18:00+00	testdata.seed	2026-11-07 11:58:00+00	testdata.seed	2026-11-07	f	\N	12	t	\N	40	2026-11-07 03:18:00+00	20.28946854472091	85.8277084717057	2026-11-07 11:58:00+00	20.28946854472091	85.8277084717057	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	520
1095	2026-11-07 03:28:00+00	testdata.seed	2026-11-07 11:54:00+00	testdata.seed	2026-11-07	f	\N	13	t	\N	26	2026-11-07 03:28:00+00	20.297437547180426	85.81679603225913	2026-11-07 11:54:00+00	20.297437547180426	85.81679603225913	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	506
1096	2026-11-07 03:08:00+00	testdata.seed	2026-11-07 11:55:00+00	testdata.seed	2026-11-07	f	\N	14	t	\N	47	2026-11-07 03:08:00+00	20.297143852700334	85.82460506625897	2026-11-07 11:55:00+00	20.297143852700334	85.82460506625897	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	527
1097	2026-11-07 03:48:00+00	testdata.seed	2026-11-07 13:12:00+00	testdata.seed	2026-11-07	f	\N	15	t	\N	84	2026-11-07 03:48:00+00	20.291372132243662	85.82797454545548	2026-11-07 13:12:00+00	20.291372132243662	85.82797454545548	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	564
1098	2026-11-07 03:38:00+00	testdata.seed	2026-11-07 12:56:00+00	testdata.seed	2026-11-07	f	\N	16	t	\N	78	2026-11-07 03:38:00+00	20.29254777717108	85.81716014027067	2026-11-07 12:56:00+00	20.29254777717108	85.81716014027067	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	558
1099	2026-11-07 03:48:00+00	testdata.seed	2026-11-07 13:37:00+00	testdata.seed	2026-11-07	f	\N	17	t	\N	109	2026-11-07 03:48:00+00	20.28660725216104	85.81963976856686	2026-11-07 13:37:00+00	20.28660725216104	85.81963976856686	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	589
1100	2026-11-07 03:46:00+00	testdata.seed	2026-11-07 11:46:00+00	testdata.seed	2026-11-07	f	\N	18	t	\N	0	2026-11-07 03:46:00+00	20.304356700915847	85.82603571701623	2026-11-07 11:46:00+00	20.304356700915847	85.82603571701623	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	480
1101	2026-11-09 03:10:00+00	testdata.seed	2026-11-09 11:34:00+00	testdata.seed	2026-11-09	f	\N	9	t	\N	24	2026-11-09 03:10:00+00	20.290026876081043	85.81865366076735	2026-11-09 11:34:00+00	20.290026876081043	85.81865366076735	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	504
1102	2026-11-09 04:01:00+00	testdata.seed	2026-11-09 08:20:00+00	testdata.seed	2026-11-09	f	\N	10	t	\N	0	2026-11-09 04:01:00+00	20.30198381083068	85.82260836909683	2026-11-09 08:20:00+00	20.30198381083068	85.82260836909683	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	259
1103	2026-11-09 03:48:00+00	testdata.seed	2026-11-09 12:27:00+00	testdata.seed	2026-11-09	f	\N	11	t	\N	39	2026-11-09 03:48:00+00	20.296394262607123	85.83229177160568	2026-11-09 12:27:00+00	20.296394262607123	85.83229177160568	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	519
1104	2026-11-09 04:00:00+00	testdata.seed	2026-11-09 12:12:00+00	testdata.seed	2026-11-09	f	\N	12	t	\N	12	2026-11-09 04:00:00+00	20.287651765488466	85.81481813848937	2026-11-09 12:12:00+00	20.287651765488466	85.81481813848937	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	492
1105	2026-11-09 03:12:00+00	testdata.seed	2026-11-09 11:32:00+00	testdata.seed	2026-11-09	f	\N	13	t	\N	20	2026-11-09 03:12:00+00	20.30441178133564	85.83080625772263	2026-11-09 11:32:00+00	20.30441178133564	85.83080625772263	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	500
1106	2026-11-09 04:10:00+00	testdata.seed	2026-11-09 12:57:00+00	testdata.seed	2026-11-09	f	\N	14	t	\N	47	2026-11-09 04:10:00+00	20.293426488823012	85.81524517295257	2026-11-09 12:57:00+00	20.293426488823012	85.81524517295257	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	527
1107	2026-11-09 03:28:00+00	testdata.seed	2026-11-09 13:09:00+00	testdata.seed	2026-11-09	f	\N	15	t	\N	101	2026-11-09 03:28:00+00	20.300132419116927	85.82432022953404	2026-11-09 13:09:00+00	20.300132419116927	85.82432022953404	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	581
1108	2026-11-09 04:03:00+00	testdata.seed	2026-11-09 13:50:00+00	testdata.seed	2026-11-09	f	\N	16	t	\N	107	2026-11-09 04:03:00+00	20.304607248218645	85.82352983655143	2026-11-09 13:50:00+00	20.304607248218645	85.82352983655143	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	587
1109	2026-11-09 04:06:00+00	testdata.seed	2026-11-09 13:05:00+00	testdata.seed	2026-11-09	f	\N	17	t	\N	59	2026-11-09 04:06:00+00	20.287749414753346	85.8283443300238	2026-11-09 13:05:00+00	20.287749414753346	85.8283443300238	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	539
1110	2026-11-10 03:22:00+00	testdata.seed	2026-11-10 07:44:00+00	testdata.seed	2026-11-10	f	\N	9	t	\N	0	2026-11-10 03:22:00+00	20.288770200769843	85.8267345456394	2026-11-10 07:44:00+00	20.288770200769843	85.8267345456394	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	262
1111	2026-11-10 03:12:00+00	testdata.seed	2026-11-10 11:57:00+00	testdata.seed	2026-11-10	f	\N	10	t	\N	45	2026-11-10 03:12:00+00	20.293593952332753	85.8198543466305	2026-11-10 11:57:00+00	20.293593952332753	85.8198543466305	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	525
1112	2026-11-10 04:08:00+00	testdata.seed	2026-11-10 12:08:00+00	testdata.seed	2026-11-10	f	\N	11	t	\N	0	2026-11-10 04:08:00+00	20.288628515739955	85.81922239635837	2026-11-10 12:08:00+00	20.288628515739955	85.81922239635837	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	480
1113	2026-11-10 03:25:00+00	testdata.seed	2026-11-10 13:07:00+00	testdata.seed	2026-11-10	f	\N	12	t	\N	102	2026-11-10 03:25:00+00	20.30279809474747	85.82517112650122	2026-11-10 13:07:00+00	20.30279809474747	85.82517112650122	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	582
1114	2026-11-10 03:27:00+00	testdata.seed	2026-11-10 11:21:00+00	testdata.seed	2026-11-10	f	\N	13	t	\N	0	2026-11-10 03:27:00+00	20.29988060404471	85.82152914757376	2026-11-10 11:21:00+00	20.29988060404471	85.82152914757376	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	474
1115	2026-11-10 03:30:00+00	testdata.seed	2026-11-10 13:19:00+00	testdata.seed	2026-11-10	f	\N	14	t	\N	109	2026-11-10 03:30:00+00	20.304648651347676	85.82252152933403	2026-11-10 13:19:00+00	20.304648651347676	85.82252152933403	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	589
1116	2026-11-10 03:17:00+00	testdata.seed	2026-11-10 11:40:00+00	testdata.seed	2026-11-10	f	\N	15	t	\N	23	2026-11-10 03:17:00+00	20.30167820286797	85.82074414501668	2026-11-10 11:40:00+00	20.30167820286797	85.82074414501668	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	503
1117	2026-11-10 04:01:00+00	testdata.seed	2026-11-10 12:41:00+00	testdata.seed	2026-11-10	f	\N	16	t	\N	40	2026-11-10 04:01:00+00	20.302268210037845	85.81481775489925	2026-11-10 12:41:00+00	20.302268210037845	85.81481775489925	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	520
1118	2026-11-10 03:25:00+00	testdata.seed	2026-11-10 11:25:00+00	testdata.seed	2026-11-10	f	\N	17	t	\N	0	2026-11-10 03:25:00+00	20.28976093128177	85.8270325737968	2026-11-10 11:25:00+00	20.28976093128177	85.8270325737968	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	480
1119	2026-11-10 03:54:00+00	testdata.seed	2026-11-10 13:38:00+00	testdata.seed	2026-11-10	f	\N	18	t	\N	104	2026-11-10 03:54:00+00	20.29466442423389	85.81744825685578	2026-11-10 13:38:00+00	20.29466442423389	85.81744825685578	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	584
1120	2026-11-11 03:47:00+00	testdata.seed	2026-11-11 13:34:00+00	testdata.seed	2026-11-11	f	\N	10	t	\N	107	2026-11-11 03:47:00+00	20.297391265134944	85.8299531836257	2026-11-11 13:34:00+00	20.297391265134944	85.8299531836257	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	587
1121	2026-11-11 03:24:00+00	testdata.seed	2026-11-11 12:24:00+00	testdata.seed	2026-11-11	f	\N	11	t	\N	60	2026-11-11 03:24:00+00	20.288736286218576	85.83419509643713	2026-11-11 12:24:00+00	20.288736286218576	85.83419509643713	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	540
1122	2026-11-11 03:11:00+00	testdata.seed	2026-11-11 11:12:00+00	testdata.seed	2026-11-11	f	\N	13	t	\N	1	2026-11-11 03:11:00+00	20.29112630254763	85.82177973691314	2026-11-11 11:12:00+00	20.29112630254763	85.82177973691314	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	481
1123	2026-11-11 03:21:00+00	testdata.seed	2026-11-11 13:05:00+00	testdata.seed	2026-11-11	f	\N	14	t	\N	104	2026-11-11 03:21:00+00	20.29460913842848	85.82848449452734	2026-11-11 13:05:00+00	20.29460913842848	85.82848449452734	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	584
1124	2026-11-11 03:16:00+00	testdata.seed	2026-11-11 11:31:00+00	testdata.seed	2026-11-11	f	\N	15	t	\N	15	2026-11-11 03:16:00+00	20.29940736080582	85.82554786665735	2026-11-11 11:31:00+00	20.29940736080582	85.82554786665735	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	495
1125	2026-11-11 03:54:00+00	testdata.seed	2026-11-11 13:08:00+00	testdata.seed	2026-11-11	f	\N	16	t	\N	74	2026-11-11 03:54:00+00	20.304039370103116	85.82968537255721	2026-11-11 13:08:00+00	20.304039370103116	85.82968537255721	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	554
1126	2026-11-11 03:48:00+00	testdata.seed	2026-11-11 13:16:00+00	testdata.seed	2026-11-11	f	\N	18	t	\N	88	2026-11-11 03:48:00+00	20.29897269308727	85.82463503473294	2026-11-11 13:16:00+00	20.29897269308727	85.82463503473294	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	568
1127	2026-11-12 03:22:00+00	testdata.seed	2026-11-12 12:12:00+00	testdata.seed	2026-11-12	f	\N	9	t	\N	50	2026-11-12 03:22:00+00	20.288057064624876	85.83424579033118	2026-11-12 12:12:00+00	20.288057064624876	85.83424579033118	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	530
1128	2026-11-12 03:29:00+00	testdata.seed	2026-11-12 11:45:00+00	testdata.seed	2026-11-12	f	\N	10	t	\N	16	2026-11-12 03:29:00+00	20.303202338906978	85.81727721070304	2026-11-12 11:45:00+00	20.303202338906978	85.81727721070304	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	496
1129	2026-11-12 03:09:00+00	testdata.seed	2026-11-12 11:05:00+00	testdata.seed	2026-11-12	f	\N	11	t	\N	0	2026-11-12 03:09:00+00	20.289492154808194	85.82038390152856	2026-11-12 11:05:00+00	20.289492154808194	85.82038390152856	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	476
1130	2026-11-12 03:41:00+00	testdata.seed	2026-11-12 12:09:00+00	testdata.seed	2026-11-12	f	\N	12	t	\N	28	2026-11-12 03:41:00+00	20.289299763743742	85.8169477481658	2026-11-12 12:09:00+00	20.289299763743742	85.8169477481658	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	508
1131	2026-11-12 03:20:00+00	testdata.seed	2026-11-12 12:51:00+00	testdata.seed	2026-11-12	f	\N	13	t	\N	91	2026-11-12 03:20:00+00	20.290686773264003	85.83330432761797	2026-11-12 12:51:00+00	20.290686773264003	85.83330432761797	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	571
1132	2026-11-12 03:24:00+00	testdata.seed	2026-11-12 11:27:00+00	testdata.seed	2026-11-12	f	\N	14	t	\N	3	2026-11-12 03:24:00+00	20.286381864247172	85.83029265051326	2026-11-12 11:27:00+00	20.286381864247172	85.83029265051326	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	483
1133	2026-11-12 03:36:00+00	testdata.seed	2026-11-12 13:20:00+00	testdata.seed	2026-11-12	f	\N	16	t	\N	104	2026-11-12 03:36:00+00	20.300404052410563	85.82114740256226	2026-11-12 13:20:00+00	20.300404052410563	85.82114740256226	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	584
1134	2026-11-12 03:55:00+00	testdata.seed	2026-11-12 12:00:00+00	testdata.seed	2026-11-12	f	\N	17	t	\N	5	2026-11-12 03:55:00+00	20.305537298120775	85.83145890735103	2026-11-12 12:00:00+00	20.305537298120775	85.83145890735103	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	485
1135	2026-11-12 03:11:00+00	testdata.seed	2026-11-12 12:17:00+00	testdata.seed	2026-11-12	f	\N	18	t	\N	66	2026-11-12 03:11:00+00	20.303276483771175	85.8217280451869	2026-11-12 12:17:00+00	20.303276483771175	85.8217280451869	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	546
1136	2026-11-13 03:18:00+00	testdata.seed	2026-11-13 12:46:00+00	testdata.seed	2026-11-13	f	\N	9	t	\N	88	2026-11-13 03:18:00+00	20.287747144523085	85.81675461027186	2026-11-13 12:46:00+00	20.287747144523085	85.81675461027186	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	568
1137	2026-11-13 03:22:00+00	testdata.seed	2026-11-13 12:22:00+00	testdata.seed	2026-11-13	f	\N	10	t	\N	60	2026-11-13 03:22:00+00	20.29877540832268	85.819769212728	2026-11-13 12:22:00+00	20.29877540832268	85.819769212728	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	540
1138	2026-11-13 03:46:00+00	testdata.seed	2026-11-13 08:22:00+00	testdata.seed	2026-11-13	f	\N	11	t	\N	0	2026-11-13 03:46:00+00	20.295321148071203	85.8166162561884	2026-11-13 08:22:00+00	20.295321148071203	85.8166162561884	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	276
1139	2026-11-13 03:19:00+00	testdata.seed	2026-11-13 11:18:00+00	testdata.seed	2026-11-13	f	\N	12	t	\N	0	2026-11-13 03:19:00+00	20.303128737244727	85.8280640114696	2026-11-13 11:18:00+00	20.303128737244727	85.8280640114696	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	479
1140	2026-11-13 03:19:00+00	testdata.seed	2026-11-13 13:03:00+00	testdata.seed	2026-11-13	f	\N	13	t	\N	104	2026-11-13 03:19:00+00	20.30451550035433	85.82238118266321	2026-11-13 13:03:00+00	20.30451550035433	85.82238118266321	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	584
1141	2026-11-13 03:49:00+00	testdata.seed	2026-11-13 12:23:00+00	testdata.seed	2026-11-13	f	\N	14	t	\N	34	2026-11-13 03:49:00+00	20.29715074966336	85.83325791574948	2026-11-13 12:23:00+00	20.29715074966336	85.83325791574948	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	514
1142	2026-11-13 03:13:00+00	testdata.seed	2026-11-13 12:22:00+00	testdata.seed	2026-11-13	f	\N	16	t	\N	69	2026-11-13 03:13:00+00	20.292707074810338	85.81557572265287	2026-11-13 12:22:00+00	20.292707074810338	85.81557572265287	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	549
1143	2026-11-13 03:40:00+00	testdata.seed	2026-11-13 13:15:00+00	testdata.seed	2026-11-13	f	\N	17	t	\N	95	2026-11-13 03:40:00+00	20.286679796525565	85.82521202400619	2026-11-13 13:15:00+00	20.286679796525565	85.82521202400619	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	575
1144	2026-11-13 03:43:00+00	testdata.seed	2026-11-13 12:01:00+00	testdata.seed	2026-11-13	f	\N	18	t	\N	18	2026-11-13 03:43:00+00	20.298853958402944	85.82629896880812	2026-11-13 12:01:00+00	20.298853958402944	85.82629896880812	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	498
1145	2026-11-14 03:13:00+00	testdata.seed	2026-11-14 12:52:00+00	testdata.seed	2026-11-14	f	\N	9	t	\N	99	2026-11-14 03:13:00+00	20.298747480354766	85.81654271131629	2026-11-14 12:52:00+00	20.298747480354766	85.81654271131629	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	579
1146	2026-11-14 04:06:00+00	testdata.seed	2026-11-14 13:05:00+00	testdata.seed	2026-11-14	f	\N	12	t	\N	59	2026-11-14 04:06:00+00	20.291339943204513	85.83047709873004	2026-11-14 13:05:00+00	20.291339943204513	85.83047709873004	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	539
1147	2026-11-14 03:09:00+00	testdata.seed	2026-11-14 12:59:00+00	testdata.seed	2026-11-14	f	\N	13	t	\N	110	2026-11-14 03:09:00+00	20.303455261637648	85.83146810320478	2026-11-14 12:59:00+00	20.303455261637648	85.83146810320478	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	590
1148	2026-11-14 03:41:00+00	testdata.seed	2026-11-14 13:03:00+00	testdata.seed	2026-11-14	f	\N	14	t	\N	82	2026-11-14 03:41:00+00	20.3004648966537	85.8157546788121	2026-11-14 13:03:00+00	20.3004648966537	85.8157546788121	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	562
1149	2026-11-14 03:49:00+00	testdata.seed	2026-11-14 13:05:00+00	testdata.seed	2026-11-14	f	\N	15	t	\N	76	2026-11-14 03:49:00+00	20.303727937083355	85.8212653660305	2026-11-14 13:05:00+00	20.303727937083355	85.8212653660305	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	556
1150	2026-11-14 03:13:00+00	testdata.seed	2026-11-14 12:15:00+00	testdata.seed	2026-11-14	f	\N	16	t	\N	62	2026-11-14 03:13:00+00	20.288178939801092	85.82620357805256	2026-11-14 12:15:00+00	20.288178939801092	85.82620357805256	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	542
1151	2026-11-14 03:23:00+00	testdata.seed	2026-11-14 11:20:00+00	testdata.seed	2026-11-14	f	\N	17	t	\N	0	2026-11-14 03:23:00+00	20.28693882201421	85.82734363870242	2026-11-14 11:20:00+00	20.28693882201421	85.82734363870242	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	477
1152	2026-11-14 03:40:00+00	testdata.seed	2026-11-14 11:49:00+00	testdata.seed	2026-11-14	f	\N	18	t	\N	9	2026-11-14 03:40:00+00	20.286144405149624	85.81853549929129	2026-11-14 11:49:00+00	20.286144405149624	85.81853549929129	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	489
1153	2026-11-16 03:41:00+00	testdata.seed	2026-11-16 11:43:00+00	testdata.seed	2026-11-16	f	\N	11	t	\N	2	2026-11-16 03:41:00+00	20.2933759989093	85.82048325589003	2026-11-16 11:43:00+00	20.2933759989093	85.82048325589003	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	482
1154	2026-11-16 04:03:00+00	testdata.seed	2026-11-16 11:55:00+00	testdata.seed	2026-11-16	f	\N	12	t	\N	0	2026-11-16 04:03:00+00	20.29280671540955	85.8191211207484	2026-11-16 11:55:00+00	20.29280671540955	85.8191211207484	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	472
1155	2026-11-16 03:23:00+00	testdata.seed	2026-11-16 12:40:00+00	testdata.seed	2026-11-16	f	\N	13	t	\N	77	2026-11-16 03:23:00+00	20.301302797905848	85.81572835413512	2026-11-16 12:40:00+00	20.301302797905848	85.81572835413512	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	557
1156	2026-11-16 03:17:00+00	testdata.seed	2026-11-16 07:28:00+00	testdata.seed	2026-11-16	f	\N	14	t	\N	0	2026-11-16 03:17:00+00	20.297164801641692	85.82334481062345	2026-11-16 07:28:00+00	20.297164801641692	85.82334481062345	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	251
1157	2026-11-16 03:10:00+00	testdata.seed	2026-11-16 12:03:00+00	testdata.seed	2026-11-16	f	\N	15	t	\N	53	2026-11-16 03:10:00+00	20.304959168441883	85.82962860055115	2026-11-16 12:03:00+00	20.304959168441883	85.82962860055115	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	533
1158	2026-11-16 03:19:00+00	testdata.seed	2026-11-16 11:53:00+00	testdata.seed	2026-11-16	f	\N	16	t	\N	34	2026-11-16 03:19:00+00	20.299889414646564	85.82444248205496	2026-11-16 11:53:00+00	20.299889414646564	85.82444248205496	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	514
1159	2026-11-16 03:17:00+00	testdata.seed	2026-11-16 11:08:00+00	testdata.seed	2026-11-16	f	\N	17	t	\N	0	2026-11-16 03:17:00+00	20.28802602760381	85.81715829531824	2026-11-16 11:08:00+00	20.28802602760381	85.81715829531824	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	471
1160	2026-11-16 04:04:00+00	testdata.seed	2026-11-16 12:15:00+00	testdata.seed	2026-11-16	f	\N	18	t	\N	11	2026-11-16 04:04:00+00	20.28873184075096	85.82919937642198	2026-11-16 12:15:00+00	20.28873184075096	85.82919937642198	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	491
1161	2026-11-17 03:41:00+00	testdata.seed	2026-11-17 12:43:00+00	testdata.seed	2026-11-17	f	\N	10	t	\N	62	2026-11-17 03:41:00+00	20.303567154526746	85.81562467382517	2026-11-17 12:43:00+00	20.303567154526746	85.81562467382517	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	542
1162	2026-11-17 03:36:00+00	testdata.seed	2026-11-17 12:49:00+00	testdata.seed	2026-11-17	f	\N	11	t	\N	73	2026-11-17 03:36:00+00	20.287861647281904	85.81827391980465	2026-11-17 12:49:00+00	20.287861647281904	85.81827391980465	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	553
1163	2026-11-17 03:08:00+00	testdata.seed	2026-11-17 10:58:00+00	testdata.seed	2026-11-17	f	\N	12	t	\N	0	2026-11-17 03:08:00+00	20.299903362942427	85.82890061139392	2026-11-17 10:58:00+00	20.299903362942427	85.82890061139392	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	470
1164	2026-11-17 03:39:00+00	testdata.seed	2026-11-17 11:33:00+00	testdata.seed	2026-11-17	f	\N	13	t	\N	0	2026-11-17 03:39:00+00	20.29872366899275	85.81681620006599	2026-11-17 11:33:00+00	20.29872366899275	85.81681620006599	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	474
1165	2026-11-17 03:47:00+00	testdata.seed	2026-11-17 12:57:00+00	testdata.seed	2026-11-17	f	\N	14	t	\N	70	2026-11-17 03:47:00+00	20.290227972929785	85.81522858525966	2026-11-17 12:57:00+00	20.290227972929785	85.81522858525966	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	550
1166	2026-11-17 03:55:00+00	testdata.seed	2026-11-17 13:23:00+00	testdata.seed	2026-11-17	f	\N	15	t	\N	88	2026-11-17 03:55:00+00	20.305353098684165	85.81877734318023	2026-11-17 13:23:00+00	20.305353098684165	85.81877734318023	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	568
1167	2026-11-17 03:53:00+00	testdata.seed	2026-11-17 13:03:00+00	testdata.seed	2026-11-17	f	\N	16	t	\N	70	2026-11-17 03:53:00+00	20.293235892345297	85.82842351416	2026-11-17 13:03:00+00	20.293235892345297	85.82842351416	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	550
1168	2026-11-17 04:07:00+00	testdata.seed	2026-11-17 13:10:00+00	testdata.seed	2026-11-17	f	\N	17	t	\N	63	2026-11-17 04:07:00+00	20.297755801588224	85.82701265944526	2026-11-17 13:10:00+00	20.297755801588224	85.82701265944526	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	543
1169	2026-11-17 03:40:00+00	testdata.seed	2026-11-17 12:24:00+00	testdata.seed	2026-11-17	f	\N	18	t	\N	44	2026-11-17 03:40:00+00	20.291994804931164	85.83294935061448	2026-11-17 12:24:00+00	20.291994804931164	85.83294935061448	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	524
1170	2026-11-18 03:10:00+00	testdata.seed	2026-11-18 07:51:00+00	testdata.seed	2026-11-18	f	\N	9	t	\N	0	2026-11-18 03:10:00+00	20.30246192745983	85.83387197253059	2026-11-18 07:51:00+00	20.30246192745983	85.83387197253059	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	281
1171	2026-11-18 03:45:00+00	testdata.seed	2026-11-18 13:19:00+00	testdata.seed	2026-11-18	f	\N	10	t	\N	94	2026-11-18 03:45:00+00	20.29578804483469	85.83042006182154	2026-11-18 13:19:00+00	20.29578804483469	85.83042006182154	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	574
1172	2026-11-18 03:10:00+00	testdata.seed	2026-11-18 12:16:00+00	testdata.seed	2026-11-18	f	\N	11	t	\N	66	2026-11-18 03:10:00+00	20.28726752297166	85.83098349296412	2026-11-18 12:16:00+00	20.28726752297166	85.83098349296412	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	546
1173	2026-11-18 03:09:00+00	testdata.seed	2026-11-18 12:58:00+00	testdata.seed	2026-11-18	f	\N	12	t	\N	109	2026-11-18 03:09:00+00	20.29039678816939	85.82187803180115	2026-11-18 12:58:00+00	20.29039678816939	85.82187803180115	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	589
1174	2026-11-18 03:47:00+00	testdata.seed	2026-11-18 11:56:00+00	testdata.seed	2026-11-18	f	\N	13	t	\N	9	2026-11-18 03:47:00+00	20.298458771994138	85.83381947610486	2026-11-18 11:56:00+00	20.298458771994138	85.83381947610486	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	489
1175	2026-11-18 03:10:00+00	testdata.seed	2026-11-18 12:02:00+00	testdata.seed	2026-11-18	f	\N	14	t	\N	52	2026-11-18 03:10:00+00	20.295463479531577	85.81841617297344	2026-11-18 12:02:00+00	20.295463479531577	85.81841617297344	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	532
1176	2026-11-18 03:40:00+00	testdata.seed	2026-11-18 13:12:00+00	testdata.seed	2026-11-18	f	\N	15	t	\N	92	2026-11-18 03:40:00+00	20.2864427933693	85.81695821823148	2026-11-18 13:12:00+00	20.2864427933693	85.81695821823148	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	572
1177	2026-11-18 04:10:00+00	testdata.seed	2026-11-18 12:13:00+00	testdata.seed	2026-11-18	f	\N	16	t	\N	3	2026-11-18 04:10:00+00	20.292897067162095	85.82258171976684	2026-11-18 12:13:00+00	20.292897067162095	85.82258171976684	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	483
1178	2026-11-18 03:14:00+00	testdata.seed	2026-11-18 11:08:00+00	testdata.seed	2026-11-18	f	\N	17	t	\N	0	2026-11-18 03:14:00+00	20.289861870373777	85.8199483094778	2026-11-18 11:08:00+00	20.289861870373777	85.8199483094778	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	474
1179	2026-11-18 04:05:00+00	testdata.seed	2026-11-18 12:37:00+00	testdata.seed	2026-11-18	f	\N	18	t	\N	32	2026-11-18 04:05:00+00	20.288104218573217	85.81755124325748	2026-11-18 12:37:00+00	20.288104218573217	85.81755124325748	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	512
1180	2026-11-19 03:08:00+00	testdata.seed	2026-11-19 12:05:00+00	testdata.seed	2026-11-19	f	\N	9	t	\N	57	2026-11-19 03:08:00+00	20.30050393333735	85.83348582530913	2026-11-19 12:05:00+00	20.30050393333735	85.83348582530913	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	537
1181	2026-11-19 03:12:00+00	testdata.seed	2026-11-19 11:32:00+00	testdata.seed	2026-11-19	f	\N	10	t	\N	20	2026-11-19 03:12:00+00	20.303290180626348	85.83172937438454	2026-11-19 11:32:00+00	20.303290180626348	85.83172937438454	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	500
1182	2026-11-19 03:52:00+00	testdata.seed	2026-11-19 12:19:00+00	testdata.seed	2026-11-19	f	\N	11	t	\N	27	2026-11-19 03:52:00+00	20.294716475586235	85.81750854320396	2026-11-19 12:19:00+00	20.294716475586235	85.81750854320396	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	507
1183	2026-11-19 03:48:00+00	testdata.seed	2026-11-19 13:11:00+00	testdata.seed	2026-11-19	f	\N	12	t	\N	83	2026-11-19 03:48:00+00	20.30539929340737	85.82881530840072	2026-11-19 13:11:00+00	20.30539929340737	85.82881530840072	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	563
1184	2026-11-19 03:31:00+00	testdata.seed	2026-11-19 11:27:00+00	testdata.seed	2026-11-19	f	\N	13	t	\N	0	2026-11-19 03:31:00+00	20.293572468332396	85.82306486093873	2026-11-19 11:27:00+00	20.293572468332396	85.82306486093873	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	476
1185	2026-11-19 03:19:00+00	testdata.seed	2026-11-19 12:01:00+00	testdata.seed	2026-11-19	f	\N	14	t	\N	42	2026-11-19 03:19:00+00	20.295312765750044	85.8308483784108	2026-11-19 12:01:00+00	20.295312765750044	85.8308483784108	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	522
1186	2026-11-19 03:57:00+00	testdata.seed	2026-11-19 12:29:00+00	testdata.seed	2026-11-19	f	\N	16	t	\N	32	2026-11-19 03:57:00+00	20.304509432633086	85.82942188624142	2026-11-19 12:29:00+00	20.304509432633086	85.82942188624142	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	512
1187	2026-11-19 03:59:00+00	testdata.seed	2026-11-19 13:02:00+00	testdata.seed	2026-11-19	f	\N	18	t	\N	63	2026-11-19 03:59:00+00	20.299371626472507	85.8275758287597	2026-11-19 13:02:00+00	20.299371626472507	85.8275758287597	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	543
1188	2026-11-20 03:55:00+00	testdata.seed	2026-11-20 12:24:00+00	testdata.seed	2026-11-20	f	\N	9	t	\N	29	2026-11-20 03:55:00+00	20.29712703752143	85.81832389224688	2026-11-20 12:24:00+00	20.29712703752143	85.81832389224688	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	509
1189	2026-11-20 03:47:00+00	testdata.seed	2026-11-20 13:21:00+00	testdata.seed	2026-11-20	f	\N	10	t	\N	94	2026-11-20 03:47:00+00	20.296985373762233	85.83196989491807	2026-11-20 13:21:00+00	20.296985373762233	85.83196989491807	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	574
1190	2026-11-20 03:22:00+00	testdata.seed	2026-11-20 12:56:00+00	testdata.seed	2026-11-20	f	\N	11	t	\N	94	2026-11-20 03:22:00+00	20.296035844292692	85.83034574726778	2026-11-20 12:56:00+00	20.296035844292692	85.83034574726778	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	574
1191	2026-11-20 03:10:00+00	testdata.seed	2026-11-20 12:38:00+00	testdata.seed	2026-11-20	f	\N	12	t	\N	88	2026-11-20 03:10:00+00	20.299826289154222	85.82995004902138	2026-11-20 12:38:00+00	20.299826289154222	85.82995004902138	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	568
1192	2026-11-20 03:58:00+00	testdata.seed	2026-11-20 13:38:00+00	testdata.seed	2026-11-20	f	\N	13	t	\N	100	2026-11-20 03:58:00+00	20.303500689527805	85.81523879389839	2026-11-20 13:38:00+00	20.303500689527805	85.81523879389839	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	580
1193	2026-11-20 03:32:00+00	testdata.seed	2026-11-20 12:24:00+00	testdata.seed	2026-11-20	f	\N	14	t	\N	52	2026-11-20 03:32:00+00	20.30369820672149	85.82910242151624	2026-11-20 12:24:00+00	20.30369820672149	85.82910242151624	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	532
1194	2026-11-20 03:54:00+00	testdata.seed	2026-11-20 13:33:00+00	testdata.seed	2026-11-20	f	\N	15	t	\N	99	2026-11-20 03:54:00+00	20.29968705968786	85.81921285016885	2026-11-20 13:33:00+00	20.29968705968786	85.81921285016885	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	579
1195	2026-11-20 03:45:00+00	testdata.seed	2026-11-20 12:56:00+00	testdata.seed	2026-11-20	f	\N	16	t	\N	71	2026-11-20 03:45:00+00	20.295817473399122	85.8324633827576	2026-11-20 12:56:00+00	20.295817473399122	85.8324633827576	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	551
1196	2026-11-20 03:26:00+00	testdata.seed	2026-11-20 11:48:00+00	testdata.seed	2026-11-20	f	\N	17	t	\N	22	2026-11-20 03:26:00+00	20.298556749248235	85.82543680866264	2026-11-20 11:48:00+00	20.298556749248235	85.82543680866264	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	502
1197	2026-11-20 03:52:00+00	testdata.seed	2026-11-20 12:25:00+00	testdata.seed	2026-11-20	f	\N	18	t	\N	33	2026-11-20 03:52:00+00	20.29900375771684	85.83058844574849	2026-11-20 12:25:00+00	20.29900375771684	85.83058844574849	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	513
1198	2026-11-21 03:22:00+00	testdata.seed	2026-11-21 12:50:00+00	testdata.seed	2026-11-21	f	\N	9	t	\N	88	2026-11-21 03:22:00+00	20.296717858519063	85.83295929804264	2026-11-21 12:50:00+00	20.296717858519063	85.83295929804264	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	568
1199	2026-11-21 04:10:00+00	testdata.seed	2026-11-21 13:19:00+00	testdata.seed	2026-11-21	f	\N	10	t	\N	69	2026-11-21 04:10:00+00	20.29002163066919	85.82887126728595	2026-11-21 13:19:00+00	20.29002163066919	85.82887126728595	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	549
1200	2026-11-21 03:53:00+00	testdata.seed	2026-11-21 13:02:00+00	testdata.seed	2026-11-21	f	\N	11	t	\N	69	2026-11-21 03:53:00+00	20.30111377541045	85.81657205057925	2026-11-21 13:02:00+00	20.30111377541045	85.81657205057925	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	549
1201	2026-11-21 03:17:00+00	testdata.seed	2026-11-21 12:31:00+00	testdata.seed	2026-11-21	f	\N	12	t	\N	74	2026-11-21 03:17:00+00	20.28749268300589	85.82614573460471	2026-11-21 12:31:00+00	20.28749268300589	85.82614573460471	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	554
1202	2026-11-21 03:22:00+00	testdata.seed	2026-11-21 12:10:00+00	testdata.seed	2026-11-21	f	\N	13	t	\N	48	2026-11-21 03:22:00+00	20.295815065785785	85.82148511554588	2026-11-21 12:10:00+00	20.295815065785785	85.82148511554588	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	528
1203	2026-11-21 03:15:00+00	testdata.seed	2026-11-21 13:01:00+00	testdata.seed	2026-11-21	f	\N	14	t	\N	106	2026-11-21 03:15:00+00	20.294325004374386	85.81772645903973	2026-11-21 13:01:00+00	20.294325004374386	85.81772645903973	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	586
1204	2026-11-21 03:38:00+00	testdata.seed	2026-11-21 13:00:00+00	testdata.seed	2026-11-21	f	\N	15	t	\N	82	2026-11-21 03:38:00+00	20.294502055516492	85.81918672249927	2026-11-21 13:00:00+00	20.294502055516492	85.81918672249927	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	562
1205	2026-11-21 03:32:00+00	testdata.seed	2026-11-21 12:51:00+00	testdata.seed	2026-11-21	f	\N	16	t	\N	79	2026-11-21 03:32:00+00	20.30215457748454	85.83125374771414	2026-11-21 12:51:00+00	20.30215457748454	85.83125374771414	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	559
1206	2026-11-21 03:45:00+00	testdata.seed	2026-11-21 13:05:00+00	testdata.seed	2026-11-21	f	\N	17	t	\N	80	2026-11-21 03:45:00+00	20.297510165635057	85.8212772671546	2026-11-21 13:05:00+00	20.297510165635057	85.8212772671546	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	560
1207	2026-11-21 03:58:00+00	testdata.seed	2026-11-21 12:07:00+00	testdata.seed	2026-11-21	f	\N	18	t	\N	9	2026-11-21 03:58:00+00	20.304562951625602	85.81513567673564	2026-11-21 12:07:00+00	20.304562951625602	85.81513567673564	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	489
1208	2026-11-23 03:40:00+00	testdata.seed	2026-11-23 12:40:00+00	testdata.seed	2026-11-23	f	\N	9	t	\N	60	2026-11-23 03:40:00+00	20.297920694554353	85.83163148202853	2026-11-23 12:40:00+00	20.297920694554353	85.83163148202853	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	540
1209	2026-11-23 03:39:00+00	testdata.seed	2026-11-23 12:50:00+00	testdata.seed	2026-11-23	f	\N	10	t	\N	71	2026-11-23 03:39:00+00	20.2889792391915	85.81889440349256	2026-11-23 12:50:00+00	20.2889792391915	85.81889440349256	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	551
1210	2026-11-23 03:54:00+00	testdata.seed	2026-11-23 11:56:00+00	testdata.seed	2026-11-23	f	\N	11	t	\N	2	2026-11-23 03:54:00+00	20.294349680649233	85.83072830468168	2026-11-23 11:56:00+00	20.294349680649233	85.83072830468168	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	482
1211	2026-11-23 03:53:00+00	testdata.seed	2026-11-23 13:15:00+00	testdata.seed	2026-11-23	f	\N	12	t	\N	82	2026-11-23 03:53:00+00	20.293731022321673	85.8204970041705	2026-11-23 13:15:00+00	20.293731022321673	85.8204970041705	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	562
1212	2026-11-23 03:45:00+00	testdata.seed	2026-11-23 13:13:00+00	testdata.seed	2026-11-23	f	\N	13	t	\N	88	2026-11-23 03:45:00+00	20.28632409631756	85.82362165402029	2026-11-23 13:13:00+00	20.28632409631756	85.82362165402029	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	568
1213	2026-11-23 03:14:00+00	testdata.seed	2026-11-23 11:30:00+00	testdata.seed	2026-11-23	f	\N	14	t	\N	16	2026-11-23 03:14:00+00	20.29331783209456	85.82907079797799	2026-11-23 11:30:00+00	20.29331783209456	85.82907079797799	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	496
1214	2026-11-23 03:36:00+00	testdata.seed	2026-11-23 12:15:00+00	testdata.seed	2026-11-23	f	\N	15	t	\N	39	2026-11-23 03:36:00+00	20.302042811153353	85.82259366110473	2026-11-23 12:15:00+00	20.302042811153353	85.82259366110473	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	519
1215	2026-11-23 04:03:00+00	testdata.seed	2026-11-23 13:23:00+00	testdata.seed	2026-11-23	f	\N	16	t	\N	80	2026-11-23 04:03:00+00	20.304134648976337	85.83173680347926	2026-11-23 13:23:00+00	20.304134648976337	85.83173680347926	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	560
1216	2026-11-23 04:04:00+00	testdata.seed	2026-11-23 12:24:00+00	testdata.seed	2026-11-23	f	\N	18	t	\N	20	2026-11-23 04:04:00+00	20.298966921118083	85.8215384778926	2026-11-23 12:24:00+00	20.298966921118083	85.8215384778926	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	500
1217	2026-11-24 04:10:00+00	testdata.seed	2026-11-24 12:45:00+00	testdata.seed	2026-11-24	f	\N	9	t	\N	35	2026-11-24 04:10:00+00	20.289058799360742	85.83134010292721	2026-11-24 12:45:00+00	20.289058799360742	85.83134010292721	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	515
1218	2026-11-24 04:09:00+00	testdata.seed	2026-11-24 13:09:00+00	testdata.seed	2026-11-24	f	\N	10	t	\N	60	2026-11-24 04:09:00+00	20.300691376495873	85.81724755791285	2026-11-24 13:09:00+00	20.300691376495873	85.81724755791285	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	540
1219	2026-11-24 03:39:00+00	testdata.seed	2026-11-24 11:38:00+00	testdata.seed	2026-11-24	f	\N	11	t	\N	0	2026-11-24 03:39:00+00	20.298433436381547	85.816239966836	2026-11-24 11:38:00+00	20.298433436381547	85.816239966836	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	479
1220	2026-11-24 03:08:00+00	testdata.seed	2026-11-24 10:59:00+00	testdata.seed	2026-11-24	f	\N	12	t	\N	0	2026-11-24 03:08:00+00	20.29265914629876	85.81746162544226	2026-11-24 10:59:00+00	20.29265914629876	85.81746162544226	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	471
1221	2026-11-24 03:08:00+00	testdata.seed	2026-11-24 11:03:00+00	testdata.seed	2026-11-24	f	\N	13	t	\N	0	2026-11-24 03:08:00+00	20.295468334312126	85.82982335789832	2026-11-24 11:03:00+00	20.295468334312126	85.82982335789832	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	475
1222	2026-11-24 03:24:00+00	testdata.seed	2026-11-24 12:30:00+00	testdata.seed	2026-11-24	f	\N	14	t	\N	66	2026-11-24 03:24:00+00	20.290971984128422	85.82757241507856	2026-11-24 12:30:00+00	20.290971984128422	85.82757241507856	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	546
1223	2026-11-24 03:41:00+00	testdata.seed	2026-11-24 11:42:00+00	testdata.seed	2026-11-24	f	\N	15	t	\N	1	2026-11-24 03:41:00+00	20.286331090420813	85.81474741371122	2026-11-24 11:42:00+00	20.286331090420813	85.81474741371122	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	481
1224	2026-11-24 03:41:00+00	testdata.seed	2026-11-24 12:08:00+00	testdata.seed	2026-11-24	f	\N	17	t	\N	27	2026-11-24 03:41:00+00	20.291784528489803	85.82786804195898	2026-11-24 12:08:00+00	20.291784528489803	85.82786804195898	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	507
1225	2026-11-24 03:07:00+00	testdata.seed	2026-11-24 11:59:00+00	testdata.seed	2026-11-24	f	\N	18	t	\N	52	2026-11-24 03:07:00+00	20.305002915998806	85.8160803301298	2026-11-24 11:59:00+00	20.305002915998806	85.8160803301298	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	532
1226	2026-11-25 03:39:00+00	testdata.seed	2026-11-25 12:19:00+00	testdata.seed	2026-11-25	f	\N	9	t	\N	40	2026-11-25 03:39:00+00	20.295163843461324	85.82986971293533	2026-11-25 12:19:00+00	20.295163843461324	85.82986971293533	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	520
1227	2026-11-25 03:18:00+00	testdata.seed	2026-11-25 12:14:00+00	testdata.seed	2026-11-25	f	\N	10	t	\N	56	2026-11-25 03:18:00+00	20.303678605007676	85.82169923544633	2026-11-25 12:14:00+00	20.303678605007676	85.82169923544633	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	536
1228	2026-11-25 03:17:00+00	testdata.seed	2026-11-25 11:41:00+00	testdata.seed	2026-11-25	f	\N	11	t	\N	24	2026-11-25 03:17:00+00	20.292532631347672	85.8331809360992	2026-11-25 11:41:00+00	20.292532631347672	85.8331809360992	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	504
1229	2026-11-25 03:43:00+00	testdata.seed	2026-11-25 12:11:00+00	testdata.seed	2026-11-25	f	\N	12	t	\N	28	2026-11-25 03:43:00+00	20.287724213252726	85.81823604179695	2026-11-25 12:11:00+00	20.287724213252726	85.81823604179695	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	508
1230	2026-11-25 04:05:00+00	testdata.seed	2026-11-25 13:16:00+00	testdata.seed	2026-11-25	f	\N	13	t	\N	71	2026-11-25 04:05:00+00	20.301205077070268	85.81474056261322	2026-11-25 13:16:00+00	20.301205077070268	85.81474056261322	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	551
1231	2026-11-25 03:47:00+00	testdata.seed	2026-11-25 12:45:00+00	testdata.seed	2026-11-25	f	\N	14	t	\N	58	2026-11-25 03:47:00+00	20.297701371937304	85.83059878733879	2026-11-25 12:45:00+00	20.297701371937304	85.83059878733879	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	538
1232	2026-11-25 03:10:00+00	testdata.seed	2026-11-25 11:34:00+00	testdata.seed	2026-11-25	f	\N	15	t	\N	24	2026-11-25 03:10:00+00	20.294517181750127	85.82425574150147	2026-11-25 11:34:00+00	20.294517181750127	85.82425574150147	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	504
1233	2026-11-25 03:06:00+00	testdata.seed	2026-11-25 11:05:00+00	testdata.seed	2026-11-25	f	\N	16	t	\N	0	2026-11-25 03:06:00+00	20.301023966545117	85.8171567963235	2026-11-25 11:05:00+00	20.301023966545117	85.8171567963235	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	479
1234	2026-11-25 03:48:00+00	testdata.seed	2026-11-25 08:28:00+00	testdata.seed	2026-11-25	f	\N	17	t	\N	0	2026-11-25 03:48:00+00	20.305479824378935	85.82516611284345	2026-11-25 08:28:00+00	20.305479824378935	85.82516611284345	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	280
1235	2026-11-25 03:38:00+00	testdata.seed	2026-11-25 12:32:00+00	testdata.seed	2026-11-25	f	\N	18	t	\N	54	2026-11-25 03:38:00+00	20.293615677921732	85.81969450546059	2026-11-25 12:32:00+00	20.293615677921732	85.81969450546059	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	534
1236	2026-11-26 03:56:00+00	testdata.seed	2026-11-26 12:46:00+00	testdata.seed	2026-11-26	f	\N	9	t	\N	50	2026-11-26 03:56:00+00	20.288349593519627	85.82950090088177	2026-11-26 12:46:00+00	20.288349593519627	85.82950090088177	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	530
1237	2026-11-26 03:38:00+00	testdata.seed	2026-11-26 11:39:00+00	testdata.seed	2026-11-26	f	\N	10	t	\N	1	2026-11-26 03:38:00+00	20.298891463498123	85.83215143163774	2026-11-26 11:39:00+00	20.298891463498123	85.83215143163774	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	481
1238	2026-11-26 03:52:00+00	testdata.seed	2026-11-26 12:59:00+00	testdata.seed	2026-11-26	f	\N	11	t	\N	67	2026-11-26 03:52:00+00	20.294687724206476	85.82931256361465	2026-11-26 12:59:00+00	20.294687724206476	85.82931256361465	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	547
1239	2026-11-26 04:10:00+00	testdata.seed	2026-11-26 13:19:00+00	testdata.seed	2026-11-26	f	\N	14	t	\N	69	2026-11-26 04:10:00+00	20.298427858669367	85.82650169943108	2026-11-26 13:19:00+00	20.298427858669367	85.82650169943108	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	549
1240	2026-11-26 03:16:00+00	testdata.seed	2026-11-26 11:11:00+00	testdata.seed	2026-11-26	f	\N	15	t	\N	0	2026-11-26 03:16:00+00	20.286530779416736	85.82163425670275	2026-11-26 11:11:00+00	20.286530779416736	85.82163425670275	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	475
1241	2026-11-26 03:56:00+00	testdata.seed	2026-11-26 13:44:00+00	testdata.seed	2026-11-26	f	\N	16	t	\N	108	2026-11-26 03:56:00+00	20.292788091007196	85.82542032303013	2026-11-26 13:44:00+00	20.292788091007196	85.82542032303013	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	588
1242	2026-11-26 03:55:00+00	testdata.seed	2026-11-26 11:55:00+00	testdata.seed	2026-11-26	f	\N	17	t	\N	0	2026-11-26 03:55:00+00	20.2973838657715	85.82449578896144	2026-11-26 11:55:00+00	20.2973838657715	85.82449578896144	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	480
1243	2026-11-26 03:18:00+00	testdata.seed	2026-11-26 11:33:00+00	testdata.seed	2026-11-26	f	\N	18	t	\N	15	2026-11-26 03:18:00+00	20.28893012188401	85.8249437293102	2026-11-26 11:33:00+00	20.28893012188401	85.8249437293102	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	495
1244	2026-11-27 03:19:00+00	testdata.seed	2026-11-27 12:55:00+00	testdata.seed	2026-11-27	f	\N	9	t	\N	96	2026-11-27 03:19:00+00	20.28943230489705	85.8226149434901	2026-11-27 12:55:00+00	20.28943230489705	85.8226149434901	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	576
1245	2026-11-27 04:03:00+00	testdata.seed	2026-11-27 12:44:00+00	testdata.seed	2026-11-27	f	\N	10	t	\N	41	2026-11-27 04:03:00+00	20.299112003246314	85.82525378468415	2026-11-27 12:44:00+00	20.299112003246314	85.82525378468415	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	521
1246	2026-11-27 03:19:00+00	testdata.seed	2026-11-27 07:45:00+00	testdata.seed	2026-11-27	f	\N	12	t	\N	0	2026-11-27 03:19:00+00	20.304164749680446	85.83282764856693	2026-11-27 07:45:00+00	20.304164749680446	85.83282764856693	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	266
1247	2026-11-27 03:15:00+00	testdata.seed	2026-11-27 12:32:00+00	testdata.seed	2026-11-27	f	\N	13	t	\N	77	2026-11-27 03:15:00+00	20.289731198297943	85.82974004352452	2026-11-27 12:32:00+00	20.289731198297943	85.82974004352452	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	557
1248	2026-11-27 03:51:00+00	testdata.seed	2026-11-27 13:18:00+00	testdata.seed	2026-11-27	f	\N	14	t	\N	87	2026-11-27 03:51:00+00	20.305785663352168	85.81990951270512	2026-11-27 13:18:00+00	20.305785663352168	85.81990951270512	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	567
1249	2026-11-27 03:09:00+00	testdata.seed	2026-11-27 11:26:00+00	testdata.seed	2026-11-27	f	\N	15	t	\N	17	2026-11-27 03:09:00+00	20.289709095637544	85.83204736684183	2026-11-27 11:26:00+00	20.289709095637544	85.83204736684183	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	497
1250	2026-11-27 03:34:00+00	testdata.seed	2026-11-27 11:58:00+00	testdata.seed	2026-11-27	f	\N	17	t	\N	24	2026-11-27 03:34:00+00	20.302145552956123	85.82683626097973	2026-11-27 11:58:00+00	20.302145552956123	85.82683626097973	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	504
1251	2026-11-27 03:27:00+00	testdata.seed	2026-11-27 12:20:00+00	testdata.seed	2026-11-27	f	\N	18	t	\N	53	2026-11-27 03:27:00+00	20.304328644443018	85.82619177251254	2026-11-27 12:20:00+00	20.304328644443018	85.82619177251254	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	533
1252	2026-11-28 03:38:00+00	testdata.seed	2026-11-28 13:08:00+00	testdata.seed	2026-11-28	f	\N	9	t	\N	90	2026-11-28 03:38:00+00	20.29077088533161	85.82769251927294	2026-11-28 13:08:00+00	20.29077088533161	85.82769251927294	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	570
1253	2026-11-28 03:55:00+00	testdata.seed	2026-11-28 13:30:00+00	testdata.seed	2026-11-28	f	\N	10	t	\N	95	2026-11-28 03:55:00+00	20.305631882202544	85.82705544953502	2026-11-28 13:30:00+00	20.305631882202544	85.82705544953502	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	575
1254	2026-11-28 03:09:00+00	testdata.seed	2026-11-28 11:29:00+00	testdata.seed	2026-11-28	f	\N	11	t	\N	20	2026-11-28 03:09:00+00	20.299196362917453	85.82224913508661	2026-11-28 11:29:00+00	20.299196362917453	85.82224913508661	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	500
1255	2026-11-28 04:06:00+00	testdata.seed	2026-11-28 12:00:00+00	testdata.seed	2026-11-28	f	\N	12	t	\N	0	2026-11-28 04:06:00+00	20.29342702366851	85.83162477137375	2026-11-28 12:00:00+00	20.29342702366851	85.83162477137375	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	474
1256	2026-11-28 03:07:00+00	testdata.seed	2026-11-28 12:05:00+00	testdata.seed	2026-11-28	f	\N	13	t	\N	58	2026-11-28 03:07:00+00	20.287850457730304	85.83281650415235	2026-11-28 12:05:00+00	20.287850457730304	85.83281650415235	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	538
1257	2026-11-28 03:48:00+00	testdata.seed	2026-11-28 13:36:00+00	testdata.seed	2026-11-28	f	\N	14	t	\N	108	2026-11-28 03:48:00+00	20.28615489386557	85.81907079360178	2026-11-28 13:36:00+00	20.28615489386557	85.81907079360178	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	588
1258	2026-11-28 03:23:00+00	testdata.seed	2026-11-28 11:42:00+00	testdata.seed	2026-11-28	f	\N	15	t	\N	19	2026-11-28 03:23:00+00	20.29764737817103	85.81681656733204	2026-11-28 11:42:00+00	20.29764737817103	85.81681656733204	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	499
1259	2026-11-28 04:08:00+00	testdata.seed	2026-11-28 13:45:00+00	testdata.seed	2026-11-28	f	\N	16	t	\N	97	2026-11-28 04:08:00+00	20.286893481582197	85.83288725888802	2026-11-28 13:45:00+00	20.286893481582197	85.83288725888802	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	577
1260	2026-11-28 04:07:00+00	testdata.seed	2026-11-28 13:45:00+00	testdata.seed	2026-11-28	f	\N	18	t	\N	98	2026-11-28 04:07:00+00	20.305285245374346	85.83127978510309	2026-11-28 13:45:00+00	20.305285245374346	85.83127978510309	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	578
1261	2026-11-30 03:18:00+00	testdata.seed	2026-11-30 12:21:00+00	testdata.seed	2026-11-30	f	\N	9	t	\N	63	2026-11-30 03:18:00+00	20.294531127915306	85.82284400706729	2026-11-30 12:21:00+00	20.294531127915306	85.82284400706729	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	543
1262	2026-11-30 03:39:00+00	testdata.seed	2026-11-30 12:44:00+00	testdata.seed	2026-11-30	f	\N	10	t	\N	65	2026-11-30 03:39:00+00	20.29882287349449	85.82549928384208	2026-11-30 12:44:00+00	20.29882287349449	85.82549928384208	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	545
1263	2026-11-30 03:31:00+00	testdata.seed	2026-11-30 11:53:00+00	testdata.seed	2026-11-30	f	\N	12	t	\N	22	2026-11-30 03:31:00+00	20.29961395296677	85.83206191197272	2026-11-30 11:53:00+00	20.29961395296677	85.83206191197272	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	502
1264	2026-11-30 03:13:00+00	testdata.seed	2026-11-30 12:10:00+00	testdata.seed	2026-11-30	f	\N	15	t	\N	57	2026-11-30 03:13:00+00	20.295124936061068	85.82858191907799	2026-11-30 12:10:00+00	20.295124936061068	85.82858191907799	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	537
1265	2026-11-30 03:26:00+00	testdata.seed	2026-11-30 12:24:00+00	testdata.seed	2026-11-30	f	\N	16	t	\N	58	2026-11-30 03:26:00+00	20.305234925114977	85.82038982677778	2026-11-30 12:24:00+00	20.305234925114977	85.82038982677778	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	538
1266	2026-11-30 03:26:00+00	testdata.seed	2026-11-30 11:25:00+00	testdata.seed	2026-11-30	f	\N	17	t	\N	0	2026-11-30 03:26:00+00	20.30196335258882	85.8235128123272	2026-11-30 11:25:00+00	20.30196335258882	85.8235128123272	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	479
1267	2026-11-30 03:27:00+00	testdata.seed	2026-11-30 12:11:00+00	testdata.seed	2026-11-30	f	\N	18	t	\N	44	2026-11-30 03:27:00+00	20.289604175466682	85.81543861625981	2026-11-30 12:11:00+00	20.289604175466682	85.81543861625981	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	524
1268	2026-11-27 04:07:00+00	testdata.seed	2026-11-27 12:46:00+00	testdata.seed	2026-11-27	f	\N	1	t	\N	39	2026-11-27 04:07:00+00	20.291679330167927	85.8270953188439	2026-11-27 12:46:00+00	20.291679330167927	85.8270953188439	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	519
1269	2026-11-28 04:10:00+00	testdata.seed	2026-11-28 12:22:00+00	testdata.seed	2026-11-28	f	\N	1	t	\N	12	2026-11-28 04:10:00+00	20.303729550906514	85.83011471517764	2026-11-28 12:22:00+00	20.303729550906514	85.83011471517764	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	492
1270	2026-12-07 03:48:00+00	testdata.seed	2026-12-07 12:22:00+00	testdata.seed	2026-12-07	f	\N	1	t	\N	34	2026-12-07 03:48:00+00	20.29804727394779	85.8149101058554	2026-12-07 12:22:00+00	20.29804727394779	85.8149101058554	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	514
1271	2026-11-27 03:20:00+00	testdata.seed	2026-11-27 11:12:00+00	testdata.seed	2026-11-27	f	\N	2	t	\N	0	2026-11-27 03:20:00+00	20.291743209442224	85.81768129076481	2026-11-27 11:12:00+00	20.291743209442224	85.81768129076481	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	472
1272	2026-11-28 03:10:00+00	testdata.seed	2026-11-28 12:20:00+00	testdata.seed	2026-11-28	f	\N	2	t	\N	70	2026-11-28 03:10:00+00	20.305243470488413	85.82141028899595	2026-11-28 12:20:00+00	20.305243470488413	85.82141028899595	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	550
1273	2026-11-30 03:16:00+00	testdata.seed	2026-11-30 11:30:00+00	testdata.seed	2026-11-30	f	\N	2	t	\N	14	2026-11-30 03:16:00+00	20.306064187094044	85.82494306074064	2026-11-30 11:30:00+00	20.306064187094044	85.82494306074064	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	494
1274	2026-12-01 03:55:00+00	testdata.seed	2026-12-01 12:15:00+00	testdata.seed	2026-12-01	f	\N	2	t	\N	20	2026-12-01 03:55:00+00	20.30032712370503	85.81698364645261	2026-12-01 12:15:00+00	20.30032712370503	85.81698364645261	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	500
1275	2026-12-02 04:03:00+00	testdata.seed	2026-12-02 12:26:00+00	testdata.seed	2026-12-02	f	\N	2	t	\N	23	2026-12-02 04:03:00+00	20.305828217950918	85.81622597466908	2026-12-02 12:26:00+00	20.305828217950918	85.81622597466908	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	503
1276	2026-12-03 03:21:00+00	testdata.seed	2026-12-03 12:38:00+00	testdata.seed	2026-12-03	f	\N	2	t	\N	77	2026-12-03 03:21:00+00	20.288987052916994	85.8147359670656	2026-12-03 12:38:00+00	20.288987052916994	85.8147359670656	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	557
1277	2026-12-04 03:48:00+00	testdata.seed	2026-12-04 13:30:00+00	testdata.seed	2026-12-04	f	\N	2	t	\N	102	2026-12-04 03:48:00+00	20.29367233755802	85.81876937878107	2026-12-04 13:30:00+00	20.29367233755802	85.81876937878107	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	582
1278	2026-12-05 03:25:00+00	testdata.seed	2026-12-05 11:34:00+00	testdata.seed	2026-12-05	f	\N	2	t	\N	9	2026-12-05 03:25:00+00	20.303039537959904	85.81986951760392	2026-12-05 11:34:00+00	20.303039537959904	85.81986951760392	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	489
1279	2026-12-07 03:54:00+00	testdata.seed	2026-12-07 13:24:00+00	testdata.seed	2026-12-07	f	\N	2	t	\N	90	2026-12-07 03:54:00+00	20.305376913011308	85.81695143745691	2026-12-07 13:24:00+00	20.305376913011308	85.81695143745691	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	570
1280	2026-12-08 03:38:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	2	t	\N	0	2026-12-08 03:38:00+00	20.29284473464545	85.81857806225766	\N	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	\N	t	f	\N	\N
1281	2026-11-26 03:18:00+00	testdata.seed	2026-11-26 11:21:00+00	testdata.seed	2026-11-26	f	\N	3	t	\N	3	2026-11-26 03:18:00+00	20.30081617639362	85.82006920582643	2026-11-26 11:21:00+00	20.30081617639362	85.82006920582643	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	483
1282	2026-11-27 03:27:00+00	testdata.seed	2026-11-27 12:39:00+00	testdata.seed	2026-11-27	f	\N	3	t	\N	72	2026-11-27 03:27:00+00	20.293803640342023	85.81930412293681	2026-11-27 12:39:00+00	20.293803640342023	85.81930412293681	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	552
1283	2026-11-28 03:23:00+00	testdata.seed	2026-11-28 12:00:00+00	testdata.seed	2026-11-28	f	\N	3	t	\N	37	2026-11-28 03:23:00+00	20.30184639575188	85.83068834397783	2026-11-28 12:00:00+00	20.30184639575188	85.83068834397783	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	517
1284	2026-11-30 03:52:00+00	testdata.seed	2026-11-30 13:31:00+00	testdata.seed	2026-11-30	f	\N	3	t	\N	99	2026-11-30 03:52:00+00	20.302786939695576	85.81671660177823	2026-11-30 13:31:00+00	20.302786939695576	85.81671660177823	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	579
1285	2026-12-01 03:44:00+00	testdata.seed	2026-12-01 12:20:00+00	testdata.seed	2026-12-01	f	\N	3	t	\N	36	2026-12-01 03:44:00+00	20.29390536526993	85.8237999055891	2026-12-01 12:20:00+00	20.29390536526993	85.8237999055891	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	516
1286	2026-12-02 03:51:00+00	testdata.seed	2026-12-02 13:32:00+00	testdata.seed	2026-12-02	f	\N	3	t	\N	101	2026-12-02 03:51:00+00	20.28927604219358	85.83149807524113	2026-12-02 13:32:00+00	20.28927604219358	85.83149807524113	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	581
1287	2026-12-03 03:23:00+00	testdata.seed	2026-12-03 11:34:00+00	testdata.seed	2026-12-03	f	\N	3	t	\N	11	2026-12-03 03:23:00+00	20.289411458154543	85.82887327834143	2026-12-03 11:34:00+00	20.289411458154543	85.82887327834143	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	491
1288	2026-12-04 03:48:00+00	testdata.seed	2026-12-04 12:22:00+00	testdata.seed	2026-12-04	f	\N	3	t	\N	34	2026-12-04 03:48:00+00	20.289997970490216	85.83334355003352	2026-12-04 12:22:00+00	20.289997970490216	85.83334355003352	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	514
1289	2026-12-05 03:29:00+00	testdata.seed	2026-12-05 07:50:00+00	testdata.seed	2026-12-05	f	\N	3	t	\N	0	2026-12-05 03:29:00+00	20.30300564522108	85.82729694353836	2026-12-05 07:50:00+00	20.30300564522108	85.82729694353836	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	261
1290	2026-12-07 03:06:00+00	testdata.seed	2026-12-07 12:48:00+00	testdata.seed	2026-12-07	f	\N	3	t	\N	102	2026-12-07 03:06:00+00	20.30324880642961	85.81992254012326	2026-12-07 12:48:00+00	20.30324880642961	85.81992254012326	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	582
1291	2026-12-08 03:35:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	3	t	\N	0	2026-12-08 03:35:00+00	20.29410693134252	85.82800399392293	\N	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	\N	t	f	\N	\N
1292	2026-11-26 03:52:00+00	testdata.seed	2026-11-26 12:56:00+00	testdata.seed	2026-11-26	f	\N	4	t	\N	64	2026-11-26 03:52:00+00	20.2972400459316	85.83306969331625	2026-11-26 12:56:00+00	20.2972400459316	85.83306969331625	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	544
1293	2026-11-27 03:06:00+00	testdata.seed	2026-11-27 11:24:00+00	testdata.seed	2026-11-27	f	\N	4	t	\N	18	2026-11-27 03:06:00+00	20.290637827316548	85.82315280571471	2026-11-27 11:24:00+00	20.290637827316548	85.82315280571471	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	498
1294	2026-11-28 03:16:00+00	testdata.seed	2026-11-28 12:44:00+00	testdata.seed	2026-11-28	f	\N	4	t	\N	88	2026-11-28 03:16:00+00	20.29117199043779	85.83401871625063	2026-11-28 12:44:00+00	20.29117199043779	85.83401871625063	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	568
1295	2026-11-30 03:23:00+00	testdata.seed	2026-11-30 11:51:00+00	testdata.seed	2026-11-30	f	\N	4	t	\N	28	2026-11-30 03:23:00+00	20.30325367240447	85.81505382503057	2026-11-30 11:51:00+00	20.30325367240447	85.81505382503057	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	508
1296	2026-12-01 03:54:00+00	testdata.seed	2026-12-01 11:47:00+00	testdata.seed	2026-12-01	f	\N	4	t	\N	0	2026-12-01 03:54:00+00	20.298332110110564	85.81817604102912	2026-12-01 11:47:00+00	20.298332110110564	85.81817604102912	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	473
1297	2026-12-02 03:35:00+00	testdata.seed	2026-12-02 12:20:00+00	testdata.seed	2026-12-02	f	\N	4	t	\N	45	2026-12-02 03:35:00+00	20.297072332983603	85.81897059361182	2026-12-02 12:20:00+00	20.297072332983603	85.81897059361182	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	525
1298	2026-12-03 03:30:00+00	testdata.seed	2026-12-03 12:47:00+00	testdata.seed	2026-12-03	f	\N	4	t	\N	77	2026-12-03 03:30:00+00	20.302968299980762	85.83163249291194	2026-12-03 12:47:00+00	20.302968299980762	85.83163249291194	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	557
1299	2026-12-04 03:09:00+00	testdata.seed	2026-12-04 12:14:00+00	testdata.seed	2026-12-04	f	\N	4	t	\N	65	2026-12-04 03:09:00+00	20.286569956885742	85.82406702769671	2026-12-04 12:14:00+00	20.286569956885742	85.82406702769671	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	545
1342	2026-12-08 04:08:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	9	t	\N	0	2026-12-08 04:08:00+00	20.294325489714478	85.83087004962974	\N	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	\N	t	f	\N	\N
1300	2026-12-05 03:17:00+00	testdata.seed	2026-12-05 11:07:00+00	testdata.seed	2026-12-05	f	\N	4	t	\N	0	2026-12-05 03:17:00+00	20.29908489019214	85.8259162432724	2026-12-05 11:07:00+00	20.29908489019214	85.8259162432724	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	470
1301	2026-12-07 03:13:00+00	testdata.seed	2026-12-07 11:08:00+00	testdata.seed	2026-12-07	f	\N	4	t	\N	0	2026-12-07 03:13:00+00	20.292746738257115	85.83356418124656	2026-12-07 11:08:00+00	20.292746738257115	85.83356418124656	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	475
1302	2026-12-08 03:30:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	4	t	\N	0	2026-12-08 03:30:00+00	20.287949004782092	85.81804808538148	\N	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	\N	t	f	\N	\N
1303	2026-11-26 03:57:00+00	testdata.seed	2026-11-26 12:47:00+00	testdata.seed	2026-11-26	f	\N	5	t	\N	50	2026-11-26 03:57:00+00	20.29844775335268	85.83090789829721	2026-11-26 12:47:00+00	20.29844775335268	85.83090789829721	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	530
1304	2026-11-27 03:31:00+00	testdata.seed	2026-11-27 08:03:00+00	testdata.seed	2026-11-27	f	\N	5	t	\N	0	2026-11-27 03:31:00+00	20.289458805301898	85.82439947816671	2026-11-27 08:03:00+00	20.289458805301898	85.82439947816671	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	272
1305	2026-11-28 03:21:00+00	testdata.seed	2026-11-28 13:05:00+00	testdata.seed	2026-11-28	f	\N	5	t	\N	104	2026-11-28 03:21:00+00	20.28770726998625	85.81722488624597	2026-11-28 13:05:00+00	20.28770726998625	85.81722488624597	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	584
1306	2026-11-30 03:41:00+00	testdata.seed	2026-11-30 12:08:00+00	testdata.seed	2026-11-30	f	\N	5	t	\N	27	2026-11-30 03:41:00+00	20.29043749695699	85.82654507631568	2026-11-30 12:08:00+00	20.29043749695699	85.82654507631568	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	507
1307	2026-12-01 03:11:00+00	testdata.seed	2026-12-01 11:52:00+00	testdata.seed	2026-12-01	f	\N	5	t	\N	41	2026-12-01 03:11:00+00	20.296098152189934	85.82755727539345	2026-12-01 11:52:00+00	20.296098152189934	85.82755727539345	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	521
1308	2026-12-02 03:48:00+00	testdata.seed	2026-12-02 11:50:00+00	testdata.seed	2026-12-02	f	\N	5	t	\N	2	2026-12-02 03:48:00+00	20.29393587869949	85.83071646952568	2026-12-02 11:50:00+00	20.29393587869949	85.83071646952568	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	482
1309	2026-12-03 03:45:00+00	testdata.seed	2026-12-03 08:35:00+00	testdata.seed	2026-12-03	f	\N	5	t	\N	0	2026-12-03 03:45:00+00	20.29711536869525	85.81534342521836	2026-12-03 08:35:00+00	20.29711536869525	85.81534342521836	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	290
1310	2026-12-04 03:19:00+00	testdata.seed	2026-12-04 11:29:00+00	testdata.seed	2026-12-04	f	\N	5	t	\N	10	2026-12-04 03:19:00+00	20.305995915698674	85.81552849245489	2026-12-04 11:29:00+00	20.305995915698674	85.81552849245489	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	490
1311	2026-12-05 04:00:00+00	testdata.seed	2026-12-05 12:30:00+00	testdata.seed	2026-12-05	f	\N	5	t	\N	30	2026-12-05 04:00:00+00	20.30555872995206	85.81660680790822	2026-12-05 12:30:00+00	20.30555872995206	85.81660680790822	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	510
1312	2026-12-07 03:55:00+00	testdata.seed	2026-12-07 13:12:00+00	testdata.seed	2026-12-07	f	\N	5	t	\N	77	2026-12-07 03:55:00+00	20.302791338580025	85.81466861063733	2026-12-07 13:12:00+00	20.302791338580025	85.81466861063733	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	557
1313	2026-12-08 03:34:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	5	t	\N	0	2026-12-08 03:34:00+00	20.29728509943427	85.82334528268963	\N	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	\N
1314	2026-11-26 03:52:00+00	testdata.seed	2026-11-26 12:04:00+00	testdata.seed	2026-11-26	f	\N	7	t	\N	12	2026-11-26 03:52:00+00	20.288680450359546	85.82223720235494	2026-11-26 12:04:00+00	20.288680450359546	85.82223720235494	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	492
1315	2026-11-30 03:15:00+00	testdata.seed	2026-11-30 12:38:00+00	testdata.seed	2026-11-30	f	\N	7	t	\N	83	2026-11-30 03:15:00+00	20.29664278971005	85.82080141334481	2026-11-30 12:38:00+00	20.29664278971005	85.82080141334481	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	563
1316	2026-12-01 03:36:00+00	testdata.seed	2026-12-01 12:47:00+00	testdata.seed	2026-12-01	f	\N	7	t	\N	71	2026-12-01 03:36:00+00	20.299412954324353	85.82922242430259	2026-12-01 12:47:00+00	20.299412954324353	85.82922242430259	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	551
1317	2026-12-02 04:01:00+00	testdata.seed	2026-12-02 12:36:00+00	testdata.seed	2026-12-02	f	\N	7	t	\N	35	2026-12-02 04:01:00+00	20.28985620388761	85.82898033241591	2026-12-02 12:36:00+00	20.28985620388761	85.82898033241591	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	515
1318	2026-12-03 03:56:00+00	testdata.seed	2026-12-03 12:40:00+00	testdata.seed	2026-12-03	f	\N	7	t	\N	44	2026-12-03 03:56:00+00	20.291492251317177	85.82706480030497	2026-12-03 12:40:00+00	20.291492251317177	85.82706480030497	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	524
1319	2026-12-04 04:00:00+00	testdata.seed	2026-12-04 12:29:00+00	testdata.seed	2026-12-04	f	\N	7	t	\N	29	2026-12-04 04:00:00+00	20.295594048847065	85.81895300798058	2026-12-04 12:29:00+00	20.295594048847065	85.81895300798058	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	509
1320	2026-12-05 04:08:00+00	testdata.seed	2026-12-05 13:09:00+00	testdata.seed	2026-12-05	f	\N	7	t	\N	61	2026-12-05 04:08:00+00	20.28715069994736	85.82072707624968	2026-12-05 13:09:00+00	20.28715069994736	85.82072707624968	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	541
1321	2026-12-07 03:05:00+00	testdata.seed	2026-12-07 11:01:00+00	testdata.seed	2026-12-07	f	\N	7	t	\N	0	2026-12-07 03:05:00+00	20.290352707178346	85.81653522285647	2026-12-07 11:01:00+00	20.290352707178346	85.81653522285647	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	476
1322	2026-12-08 04:04:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	7	t	\N	0	2026-12-08 04:04:00+00	20.30440557294948	85.82520654778695	\N	\N	\N	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	\N
1323	2026-11-28 03:17:00+00	testdata.seed	2026-11-28 12:18:00+00	testdata.seed	2026-11-28	f	\N	8	t	\N	61	2026-11-28 03:17:00+00	20.297017717911654	85.82848140485302	2026-11-28 12:18:00+00	20.297017717911654	85.82848140485302	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	541
1324	2026-11-30 03:57:00+00	testdata.seed	2026-11-30 13:16:00+00	testdata.seed	2026-11-30	f	\N	8	t	\N	79	2026-11-30 03:57:00+00	20.298906624497814	85.81969296224042	2026-11-30 13:16:00+00	20.298906624497814	85.81969296224042	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	559
1325	2026-12-01 03:35:00+00	testdata.seed	2026-12-01 12:24:00+00	testdata.seed	2026-12-01	f	\N	8	t	\N	49	2026-12-01 03:35:00+00	20.298692893405256	85.83122915967668	2026-12-01 12:24:00+00	20.298692893405256	85.83122915967668	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	529
1326	2026-12-02 04:01:00+00	testdata.seed	2026-12-02 08:34:00+00	testdata.seed	2026-12-02	f	\N	8	t	\N	0	2026-12-02 04:01:00+00	20.30250144631865	85.81682843110966	2026-12-02 08:34:00+00	20.30250144631865	85.81682843110966	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	273
1327	2026-12-03 03:27:00+00	testdata.seed	2026-12-03 12:46:00+00	testdata.seed	2026-12-03	f	\N	8	t	\N	79	2026-12-03 03:27:00+00	20.29504620342828	85.82294900694009	2026-12-03 12:46:00+00	20.29504620342828	85.82294900694009	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	559
1328	2026-12-04 03:39:00+00	testdata.seed	2026-12-04 13:11:00+00	testdata.seed	2026-12-04	f	\N	8	t	\N	92	2026-12-04 03:39:00+00	20.30024686205533	85.8311499745948	2026-12-04 13:11:00+00	20.30024686205533	85.8311499745948	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	572
1329	2026-12-05 04:04:00+00	testdata.seed	2026-12-05 08:21:00+00	testdata.seed	2026-12-05	f	\N	8	t	\N	0	2026-12-05 04:04:00+00	20.28821339398333	85.82680249426765	2026-12-05 08:21:00+00	20.28821339398333	85.82680249426765	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	257
1330	2026-12-07 04:03:00+00	testdata.seed	2026-12-07 13:50:00+00	testdata.seed	2026-12-07	f	\N	8	t	\N	107	2026-12-07 04:03:00+00	20.28958765784131	85.81721459593025	2026-12-07 13:50:00+00	20.28958765784131	85.81721459593025	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	587
1331	2026-12-08 03:28:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	8	t	\N	0	2026-12-08 03:28:00+00	20.297112291948608	85.82717420873203	\N	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	\N	t	f	\N	\N
1336	2026-12-01 03:59:00+00	testdata.seed	2026-12-01 13:44:00+00	testdata.seed	2026-12-01	f	\N	9	t	\N	105	2026-12-01 03:59:00+00	20.30538512831106	85.82326621556666	2026-12-01 13:44:00+00	20.30538512831106	85.82326621556666	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	585
1337	2026-12-02 03:14:00+00	testdata.seed	2026-12-02 12:36:00+00	testdata.seed	2026-12-02	f	\N	9	t	\N	82	2026-12-02 03:14:00+00	20.305048194017083	85.82001453199051	2026-12-02 12:36:00+00	20.305048194017083	85.82001453199051	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	562
1338	2026-12-03 03:07:00+00	testdata.seed	2026-12-03 12:15:00+00	testdata.seed	2026-12-03	f	\N	9	t	\N	68	2026-12-03 03:07:00+00	20.304315037665084	85.83159182379194	2026-12-03 12:15:00+00	20.304315037665084	85.83159182379194	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	548
1339	2026-12-04 03:49:00+00	testdata.seed	2026-12-04 11:56:00+00	testdata.seed	2026-12-04	f	\N	9	t	\N	7	2026-12-04 03:49:00+00	20.299544170114213	85.82643030089375	2026-12-04 11:56:00+00	20.299544170114213	85.82643030089375	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	487
1340	2026-12-05 03:23:00+00	testdata.seed	2026-12-05 11:45:00+00	testdata.seed	2026-12-05	f	\N	9	t	\N	22	2026-12-05 03:23:00+00	20.29838789794826	85.81544495486779	2026-12-05 11:45:00+00	20.29838789794826	85.81544495486779	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	502
1341	2026-12-07 03:58:00+00	testdata.seed	2026-12-07 12:21:00+00	testdata.seed	2026-12-07	f	\N	9	t	\N	23	2026-12-07 03:58:00+00	20.296652610014966	85.830054243014	2026-12-07 12:21:00+00	20.296652610014966	85.830054243014	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	503
1347	2026-12-01 03:05:00+00	testdata.seed	2026-12-01 12:46:00+00	testdata.seed	2026-12-01	f	\N	10	t	\N	101	2026-12-01 03:05:00+00	20.288446127561517	85.83148844221765	2026-12-01 12:46:00+00	20.288446127561517	85.83148844221765	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	581
1348	2026-12-02 03:38:00+00	testdata.seed	2026-12-02 13:18:00+00	testdata.seed	2026-12-02	f	\N	10	t	\N	100	2026-12-02 03:38:00+00	20.301437018997614	85.82641694110272	2026-12-02 13:18:00+00	20.301437018997614	85.82641694110272	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	580
1349	2026-12-03 04:09:00+00	testdata.seed	2026-12-03 13:08:00+00	testdata.seed	2026-12-03	f	\N	10	t	\N	59	2026-12-03 04:09:00+00	20.289820309935028	85.82823600154742	2026-12-03 13:08:00+00	20.289820309935028	85.82823600154742	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	539
1350	2026-12-04 03:19:00+00	testdata.seed	2026-12-04 12:47:00+00	testdata.seed	2026-12-04	f	\N	10	t	\N	88	2026-12-04 03:19:00+00	20.294138967534	85.82611942546947	2026-12-04 12:47:00+00	20.294138967534	85.82611942546947	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	568
1351	2026-12-05 03:21:00+00	testdata.seed	2026-12-05 12:55:00+00	testdata.seed	2026-12-05	f	\N	10	t	\N	94	2026-12-05 03:21:00+00	20.28669311162572	85.81937298557779	2026-12-05 12:55:00+00	20.28669311162572	85.81937298557779	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	574
1352	2026-12-07 03:17:00+00	testdata.seed	2026-12-07 11:38:00+00	testdata.seed	2026-12-07	f	\N	10	t	\N	21	2026-12-07 03:17:00+00	20.305063145661787	85.8313806849241	2026-12-07 11:38:00+00	20.305063145661787	85.8313806849241	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	501
1353	2026-12-08 03:41:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	10	t	\N	0	2026-12-08 03:41:00+00	20.295406354167866	85.83355871821051	\N	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	\N	t	f	\N	\N
1355	2026-11-27 03:29:00+00	testdata.seed	2026-11-27 07:47:00+00	testdata.seed	2026-11-27	f	\N	11	t	\N	0	2026-11-27 03:29:00+00	20.305688290761257	85.82348736796472	2026-11-27 07:47:00+00	20.305688290761257	85.82348736796472	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	258
1357	2026-11-30 03:16:00+00	testdata.seed	2026-11-30 11:23:00+00	testdata.seed	2026-11-30	f	\N	11	t	\N	7	2026-11-30 03:16:00+00	20.305361988150878	85.82272522361838	2026-11-30 11:23:00+00	20.305361988150878	85.82272522361838	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	487
1358	2026-12-01 03:59:00+00	testdata.seed	2026-12-01 12:59:00+00	testdata.seed	2026-12-01	f	\N	11	t	\N	60	2026-12-01 03:59:00+00	20.303619391619318	85.81457048696211	2026-12-01 12:59:00+00	20.303619391619318	85.81457048696211	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	540
1359	2026-12-02 03:10:00+00	testdata.seed	2026-12-02 07:40:00+00	testdata.seed	2026-12-02	f	\N	11	t	\N	0	2026-12-02 03:10:00+00	20.30082301210331	85.81542585264049	2026-12-02 07:40:00+00	20.30082301210331	85.81542585264049	\N	\N	\N	TEST_DATA	HALF_DAY	\N	t	f	\N	270
1360	2026-12-03 03:35:00+00	testdata.seed	2026-12-03 13:22:00+00	testdata.seed	2026-12-03	f	\N	11	t	\N	107	2026-12-03 03:35:00+00	20.299020795021804	85.82712195762808	2026-12-03 13:22:00+00	20.299020795021804	85.82712195762808	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	587
1361	2026-12-04 03:35:00+00	testdata.seed	2026-12-04 11:59:00+00	testdata.seed	2026-12-04	f	\N	11	t	\N	24	2026-12-04 03:35:00+00	20.293199129538042	85.82063396735867	2026-12-04 11:59:00+00	20.293199129538042	85.82063396735867	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	504
1362	2026-12-05 03:39:00+00	testdata.seed	2026-12-05 11:38:00+00	testdata.seed	2026-12-05	f	\N	11	t	\N	0	2026-12-05 03:39:00+00	20.294876525123275	85.83062782850202	2026-12-05 11:38:00+00	20.294876525123275	85.83062782850202	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	479
1363	2026-12-07 03:38:00+00	testdata.seed	2026-12-07 11:34:00+00	testdata.seed	2026-12-07	f	\N	11	t	\N	0	2026-12-07 03:38:00+00	20.299798355754223	85.82845151959354	2026-12-07 11:34:00+00	20.299798355754223	85.82845151959354	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	476
1364	2026-12-08 03:24:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	11	t	\N	0	2026-12-08 03:24:00+00	20.30343403830428	85.82211541970366	\N	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	\N	t	f	\N	\N
1365	2026-11-26 03:33:00+00	testdata.seed	2026-11-26 12:25:00+00	testdata.seed	2026-11-26	f	\N	12	t	\N	52	2026-11-26 03:33:00+00	20.301721315735968	85.82187955021878	2026-11-26 12:25:00+00	20.301721315735968	85.82187955021878	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	532
1369	2026-12-01 03:49:00+00	testdata.seed	2026-12-01 11:43:00+00	testdata.seed	2026-12-01	f	\N	12	t	\N	0	2026-12-01 03:49:00+00	20.299675727232117	85.82003359253554	2026-12-01 11:43:00+00	20.299675727232117	85.82003359253554	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	474
1370	2026-12-02 03:50:00+00	testdata.seed	2026-12-02 12:59:00+00	testdata.seed	2026-12-02	f	\N	12	t	\N	69	2026-12-02 03:50:00+00	20.289602009512276	85.82556874231328	2026-12-02 12:59:00+00	20.289602009512276	85.82556874231328	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	549
1371	2026-12-03 03:13:00+00	testdata.seed	2026-12-03 13:01:00+00	testdata.seed	2026-12-03	f	\N	12	t	\N	108	2026-12-03 03:13:00+00	20.289285520990326	85.82571207385065	2026-12-03 13:01:00+00	20.289285520990326	85.82571207385065	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	588
1372	2026-12-04 03:14:00+00	testdata.seed	2026-12-04 12:19:00+00	testdata.seed	2026-12-04	f	\N	12	t	\N	65	2026-12-04 03:14:00+00	20.302604191904074	85.82609981889085	2026-12-04 12:19:00+00	20.302604191904074	85.82609981889085	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	545
1373	2026-12-05 03:47:00+00	testdata.seed	2026-12-05 12:31:00+00	testdata.seed	2026-12-05	f	\N	12	t	\N	44	2026-12-05 03:47:00+00	20.29884037373629	85.8168779492387	2026-12-05 12:31:00+00	20.29884037373629	85.8168779492387	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	524
1374	2026-12-07 03:36:00+00	testdata.seed	2026-12-07 12:41:00+00	testdata.seed	2026-12-07	f	\N	12	t	\N	65	2026-12-07 03:36:00+00	20.287156877417445	85.82846943783059	2026-12-07 12:41:00+00	20.287156877417445	85.82846943783059	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	545
1375	2026-12-08 03:47:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	12	t	\N	0	2026-12-08 03:47:00+00	20.302511866840554	85.81970399664938	\N	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	\N	t	f	\N	\N
1376	2026-11-26 03:58:00+00	testdata.seed	2026-11-26 12:16:00+00	testdata.seed	2026-11-26	f	\N	13	t	\N	18	2026-11-26 03:58:00+00	20.296223368426404	85.83225746640981	2026-11-26 12:16:00+00	20.296223368426404	85.83225746640981	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	498
1379	2026-11-30 04:06:00+00	testdata.seed	2026-11-30 12:16:00+00	testdata.seed	2026-11-30	f	\N	13	t	\N	10	2026-11-30 04:06:00+00	20.2894658460355	85.83079859864117	2026-11-30 12:16:00+00	20.2894658460355	85.83079859864117	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	490
1380	2026-12-01 03:43:00+00	testdata.seed	2026-12-01 12:22:00+00	testdata.seed	2026-12-01	f	\N	13	t	\N	39	2026-12-01 03:43:00+00	20.29433490336682	85.81674761110988	2026-12-01 12:22:00+00	20.29433490336682	85.81674761110988	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	519
1381	2026-12-03 03:14:00+00	testdata.seed	2026-12-03 11:23:00+00	testdata.seed	2026-12-03	f	\N	13	t	\N	9	2026-12-03 03:14:00+00	20.292617174645997	85.82736792587713	2026-12-03 11:23:00+00	20.292617174645997	85.82736792587713	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	489
1382	2026-12-05 03:24:00+00	testdata.seed	2026-12-05 12:02:00+00	testdata.seed	2026-12-05	f	\N	13	t	\N	38	2026-12-05 03:24:00+00	20.288410496805195	85.8216772027241	2026-12-05 12:02:00+00	20.288410496805195	85.8216772027241	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	518
1383	2026-12-07 03:15:00+00	testdata.seed	2026-12-07 12:51:00+00	testdata.seed	2026-12-07	f	\N	13	t	\N	96	2026-12-07 03:15:00+00	20.29967352630516	85.83340539030661	2026-12-07 12:51:00+00	20.29967352630516	85.83340539030661	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	576
1384	2026-12-08 03:19:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	13	t	\N	0	2026-12-08 03:19:00+00	20.299529495368603	85.825350696656	\N	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	\N	t	f	\N	\N
1388	2026-11-30 03:44:00+00	testdata.seed	2026-11-30 12:31:00+00	testdata.seed	2026-11-30	f	\N	14	t	\N	47	2026-11-30 03:44:00+00	20.303768257735655	85.81846829695714	2026-11-30 12:31:00+00	20.303768257735655	85.81846829695714	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	527
1389	2026-12-01 03:59:00+00	testdata.seed	2026-12-01 13:10:00+00	testdata.seed	2026-12-01	f	\N	14	t	\N	71	2026-12-01 03:59:00+00	20.30258354764213	85.82455640109092	2026-12-01 13:10:00+00	20.30258354764213	85.82455640109092	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	551
1390	2026-12-02 03:19:00+00	testdata.seed	2026-12-02 12:53:00+00	testdata.seed	2026-12-02	f	\N	14	t	\N	94	2026-12-02 03:19:00+00	20.30012517386738	85.82914847102364	2026-12-02 12:53:00+00	20.30012517386738	85.82914847102364	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	574
1391	2026-12-03 04:10:00+00	testdata.seed	2026-12-03 12:49:00+00	testdata.seed	2026-12-03	f	\N	14	t	\N	39	2026-12-03 04:10:00+00	20.29937296220634	85.82480687453808	2026-12-03 12:49:00+00	20.29937296220634	85.82480687453808	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	519
1392	2026-12-04 03:53:00+00	testdata.seed	2026-12-04 12:31:00+00	testdata.seed	2026-12-04	f	\N	14	t	\N	38	2026-12-04 03:53:00+00	20.29877784560222	85.81935459783863	2026-12-04 12:31:00+00	20.29877784560222	85.81935459783863	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	518
1393	2026-12-05 04:04:00+00	testdata.seed	2026-12-05 12:34:00+00	testdata.seed	2026-12-05	f	\N	14	t	\N	30	2026-12-05 04:04:00+00	20.298914693962804	85.82644196339342	2026-12-05 12:34:00+00	20.298914693962804	85.82644196339342	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	510
1394	2026-12-07 03:45:00+00	testdata.seed	2026-12-07 13:01:00+00	testdata.seed	2026-12-07	f	\N	14	t	\N	76	2026-12-07 03:45:00+00	20.299255294019076	85.82164720197892	2026-12-07 13:01:00+00	20.299255294019076	85.82164720197892	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	556
1395	2026-12-08 04:01:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	14	t	\N	0	2026-12-08 04:01:00+00	20.300933941095245	85.82953715363354	\N	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	\N	t	f	\N	\N
1400	2026-12-02 04:10:00+00	testdata.seed	2026-12-02 12:53:00+00	testdata.seed	2026-12-02	f	\N	15	t	\N	43	2026-12-02 04:10:00+00	20.291634855974255	85.832467476749	2026-12-02 12:53:00+00	20.291634855974255	85.832467476749	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	523
1401	2026-12-03 04:03:00+00	testdata.seed	2026-12-03 12:51:00+00	testdata.seed	2026-12-03	f	\N	15	t	\N	48	2026-12-03 04:03:00+00	20.294197773909772	85.82371401697424	2026-12-03 12:51:00+00	20.294197773909772	85.82371401697424	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	528
1402	2026-12-04 03:37:00+00	testdata.seed	2026-12-04 13:12:00+00	testdata.seed	2026-12-04	f	\N	15	t	\N	95	2026-12-04 03:37:00+00	20.290946108666272	85.82457810712415	2026-12-04 13:12:00+00	20.290946108666272	85.82457810712415	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	575
1403	2026-12-05 03:33:00+00	testdata.seed	2026-12-05 12:55:00+00	testdata.seed	2026-12-05	f	\N	15	t	\N	82	2026-12-05 03:33:00+00	20.289192758865365	85.82214795847923	2026-12-05 12:55:00+00	20.289192758865365	85.82214795847923	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	562
1404	2026-12-08 03:06:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	15	t	\N	0	2026-12-08 03:06:00+00	20.290637309174365	85.82615269138893	\N	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	\N	t	f	\N	\N
1406	2026-11-27 03:47:00+00	testdata.seed	2026-11-27 11:56:00+00	testdata.seed	2026-11-27	f	\N	16	t	\N	9	2026-11-27 03:47:00+00	20.29470954560192	85.82727840534307	2026-11-27 11:56:00+00	20.29470954560192	85.82727840534307	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	489
1409	2026-12-01 03:54:00+00	testdata.seed	2026-12-01 12:18:00+00	testdata.seed	2026-12-01	f	\N	16	t	\N	24	2026-12-01 03:54:00+00	20.29088229338368	85.81477111483139	2026-12-01 12:18:00+00	20.29088229338368	85.81477111483139	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	504
1410	2026-12-02 03:34:00+00	testdata.seed	2026-12-02 12:20:00+00	testdata.seed	2026-12-02	f	\N	16	t	\N	46	2026-12-02 03:34:00+00	20.297400886957696	85.8310281313884	2026-12-02 12:20:00+00	20.297400886957696	85.8310281313884	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	526
1411	2026-12-03 03:42:00+00	testdata.seed	2026-12-03 12:09:00+00	testdata.seed	2026-12-03	f	\N	16	t	\N	27	2026-12-03 03:42:00+00	20.290810457705444	85.81505274150959	2026-12-03 12:09:00+00	20.290810457705444	85.81505274150959	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	507
1412	2026-12-04 03:41:00+00	testdata.seed	2026-12-04 12:53:00+00	testdata.seed	2026-12-04	f	\N	16	t	\N	72	2026-12-04 03:41:00+00	20.293647273298664	85.81534170741452	2026-12-04 12:53:00+00	20.293647273298664	85.81534170741452	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	552
1413	2026-12-05 03:29:00+00	testdata.seed	2026-12-05 12:01:00+00	testdata.seed	2026-12-05	f	\N	16	t	\N	32	2026-12-05 03:29:00+00	20.295441664377737	85.82725366955312	2026-12-05 12:01:00+00	20.295441664377737	85.82725366955312	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	512
1414	2026-12-07 03:07:00+00	testdata.seed	2026-12-07 11:10:00+00	testdata.seed	2026-12-07	f	\N	16	t	\N	3	2026-12-07 03:07:00+00	20.29625710582743	85.82701424900878	2026-12-07 11:10:00+00	20.29625710582743	85.82701424900878	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	483
1415	2026-12-08 03:39:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	16	t	\N	0	2026-12-08 03:39:00+00	20.302659720797053	85.81710685527995	\N	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	\N	t	f	\N	\N
1418	2026-11-28 03:35:00+00	testdata.seed	2026-11-28 12:39:00+00	testdata.seed	2026-11-28	f	\N	17	t	\N	64	2026-11-28 03:35:00+00	20.30000650410654	85.82706433914684	2026-11-28 12:39:00+00	20.30000650410654	85.82706433914684	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	544
1420	2026-12-01 03:32:00+00	testdata.seed	2026-12-01 12:55:00+00	testdata.seed	2026-12-01	f	\N	17	t	\N	83	2026-12-01 03:32:00+00	20.302024159195447	85.82517490638148	2026-12-01 12:55:00+00	20.302024159195447	85.82517490638148	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	563
1421	2026-12-02 03:25:00+00	testdata.seed	2026-12-02 12:53:00+00	testdata.seed	2026-12-02	f	\N	17	t	\N	88	2026-12-02 03:25:00+00	20.3017372869468	85.8168986465713	2026-12-02 12:53:00+00	20.3017372869468	85.8168986465713	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	568
1422	2026-12-03 03:24:00+00	testdata.seed	2026-12-03 12:43:00+00	testdata.seed	2026-12-03	f	\N	17	t	\N	79	2026-12-03 03:24:00+00	20.286137121868688	85.83068815127776	2026-12-03 12:43:00+00	20.286137121868688	85.83068815127776	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	559
1423	2026-12-05 03:28:00+00	testdata.seed	2026-12-05 12:04:00+00	testdata.seed	2026-12-05	f	\N	17	t	\N	36	2026-12-05 03:28:00+00	20.30055633791765	85.83050704671257	2026-12-05 12:04:00+00	20.30055633791765	85.83050704671257	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	516
1424	2026-12-07 03:06:00+00	testdata.seed	2026-12-07 11:16:00+00	testdata.seed	2026-12-07	f	\N	17	t	\N	10	2026-12-07 03:06:00+00	20.289680507811394	85.81737934436039	2026-12-07 11:16:00+00	20.289680507811394	85.81737934436039	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	490
1425	2026-12-08 03:07:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	17	t	\N	0	2026-12-08 03:07:00+00	20.29384938462235	85.82905294857294	\N	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	\N	t	f	\N	\N
1429	2026-12-01 03:13:00+00	testdata.seed	2026-12-01 12:26:00+00	testdata.seed	2026-12-01	f	\N	18	t	\N	73	2026-12-01 03:13:00+00	20.302659496691785	85.8146763873079	2026-12-01 12:26:00+00	20.302659496691785	85.8146763873079	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	553
1430	2026-12-02 03:42:00+00	testdata.seed	2026-12-02 13:14:00+00	testdata.seed	2026-12-02	f	\N	18	t	\N	92	2026-12-02 03:42:00+00	20.29328917215955	85.83345711755062	2026-12-02 13:14:00+00	20.29328917215955	85.83345711755062	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	572
1431	2026-12-04 03:45:00+00	testdata.seed	2026-12-04 12:54:00+00	testdata.seed	2026-12-04	f	\N	18	t	\N	69	2026-12-04 03:45:00+00	20.291884886428523	85.82710163382343	2026-12-04 12:54:00+00	20.291884886428523	85.82710163382343	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	549
1432	2026-12-05 03:55:00+00	testdata.seed	2026-12-05 13:21:00+00	testdata.seed	2026-12-05	f	\N	18	t	\N	86	2026-12-05 03:55:00+00	20.293275385383126	85.83078701277768	2026-12-05 13:21:00+00	20.293275385383126	85.83078701277768	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	566
1433	2026-12-07 04:04:00+00	testdata.seed	2026-12-07 12:52:00+00	testdata.seed	2026-12-07	f	\N	18	t	\N	48	2026-12-07 04:04:00+00	20.302971507106832	85.83010156811665	2026-12-07 12:52:00+00	20.302971507106832	85.83010156811665	\N	\N	\N	TEST_DATA	PRESENT	\N	t	t	Site work completed as planned	528
1434	2026-12-08 03:45:00+00	testdata.seed	2026-12-08 08:30:00+00	testdata.seed	2026-12-08	f	\N	18	t	\N	0	2026-12-08 03:45:00+00	20.297335140925473	85.81712662468023	\N	\N	\N	\N	\N	\N	TEST_DATA	PRESENT	\N	t	f	\N	\N
\.


--
-- Data for Name: business_partners; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.business_partners (id, created_at, created_by, updated_at, updated_by, active, address_line, bank_account_no, bank_name, category, city, code, contact_person, email, gstin, ifsc_code, kind, name, notes, our_vendor_code, pan, phone, pincode, state) FROM stdin;
3	2026-12-07 13:13:56.961425+00	admin@hrms.local	2026-12-07 13:13:56.967425+00	admin@hrms.local	t	HO.NO.9-544/6/31A, Shaha Bazar Road\nKalaburagi Head Post Office, SHAKE ROZA\nKalaburagi, Karnataka, \nState Name: Karnataka,	\N	\N	\N	Kalaburagi	CL-0003	Satyabrata Bhoi	BhoiSatyabrata@gmail.com	29BOPPN7533J1Z1	\N	CLIENT	KVR INFRA	\N	28	AOTPC9958A	020-27123456	585101	Karnataka
4	2026-12-07 13:17:58.864221+00	admin@hrms.local	2026-12-07 13:17:58.86822+00	admin@hrms.local	t	M/S Megha Engineering &Infrastructures Ltd.  Floor, Plot- 297, Nigam house oppsite to Madhuban kalyan mandap , saheed nagar , Bhubaneswar , odisha- 751002	\N	\N	\N	Bhubaneswar	CL-0004	Satyabrata Bhoi	BhoiSatyabrata@gmail.com	\N	\N	CLIENT	M/S Megha Engineering &Infrastructures Ltd.	\N	28	AOTPC9958A	020-27123456	585101	odisha
\.


--
-- Data for Name: candidate_verifications; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.candidate_verifications (id, created_at, created_by, updated_at, updated_by, candidate_id, document_url, remarks, status, verification_kind, verification_type) FROM stdin;
\.


--
-- Data for Name: candidates; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.candidates (id, created_at, created_by, updated_at, updated_by, applied_position, converted_employee_id, email, experience_years, full_name, phone_number, rating, resume_url, source, status) FROM stdin;
3	2026-11-23 05:25:50.852829+00	admin@hrms.local	2026-11-23 05:29:44.628324+00	admin@hrms.local	semiskilled	\N	ramkumar@gmail.com	\N	ramkumar	\N	\N	\N	PORTAL	HIRED
5	2026-11-23 05:29:16.018052+00	admin@hrms.local	2026-11-23 05:29:47.973308+00	admin@hrms.local	highskieeld	\N	Surajdash@gmailcom	\N	suraj dash	\N	\N	\N	PORTAL	HIRED
4	2026-11-23 05:26:51.999823+00	admin@hrms.local	2026-11-23 05:29:50.50348+00	admin@hrms.local	unskilled	\N	alokkumarpandey@gmail.com	\N	alok kumar pandey	\N	\N	\N	PORTAL	HIRED
2	2026-11-23 05:23:47.945702+00	admin@hrms.local	2026-11-23 05:29:55.585028+00	admin@hrms.local	skilled	\N	nirojkumar@gmail.com	\N	niroj	\N	\N	\N	PORTAL	HIRED
1	2026-09-26 11:26:19.513363+00	admin@hrms.local	2026-11-23 11:06:08.856582+00	admin@hrms.local	Backend Dev	\N	cand1@example.com	\N	Test Candidate	\N	\N	\N	PORTAL	HIRED
\.


--
-- Data for Name: claim_attachments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.claim_attachments (id, created_at, created_by, updated_at, updated_by, claim_id, content_type, file_name, size_bytes, stored_name) FROM stdin;
2	2026-11-25 16:59:12.053478+00	admin@hrms.local	2026-11-25 16:59:12.053478+00	admin@hrms.local	4	image/png	Screenshot 2026-08-12 190219.png	107102	324b181f-67af-459d-83d3-04726283dfab.png
3	2026-12-05 11:45:43.047064+00	admin@hrms.local	2026-12-05 11:45:43.047064+00	admin@hrms.local	5	application/pdf	School-Management-User-Manual.pdf	2665575	5a6697f9-481a-4f62-8bad-1862517c0151.pdf
\.


--
-- Data for Name: client_invoices; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.client_invoices (id, created_at, created_by, updated_at, updated_by, amount_with_gst, amount_without_gst, bill_type, client_id, client_name, eway_bill_no, gst_amount, invoice_date, invoice_no, payment_status, project_name, ra_bill_no, work_order_no, invoice_data) FROM stdin;
5	2026-12-08 05:11:52.005649+00	admin@hrms.local	2026-12-08 05:34:11.862103+00	admin@hrms.local	16519933.92	13999944.00	Erection	3	KVR INFRA	123456612222	2519989.92	2026-12-08	AE/KI/26-27/3	PAID	test	RA-2	test	\N
7	2026-12-08 05:20:04.699175+00	admin@hrms.local	2026-12-08 05:34:23.247079+00	admin@hrms.local	16519933.92	13999944.00	O&M	3	KVR INFRA	122343345556	2519989.92	2026-12-08	AE/KI/26-27/4	PARTIAL	testom	RA-2	12	\N
9	2026-12-08 05:42:28.911585+00	admin@hrms.local	2026-12-08 06:11:04.908454+00	admin@hrms.local	16519933.92	13999944.00	Supply	3	KVR INFRA	123455677912	2519989.92	2026-12-08	AE/KI/26-27/5	UNPAID	test	ra2	test	<!DOCTYPE html>\n<html><head><meta charset="utf-8" />\n<title>Invoice AE/KI/26-27/5</title>\n<style>\n  @page { size: A4; margin: 12mm; }\n  * { box-sizing: border-box; }\n  body { font-family: Arial, Helvetica, sans-serif; font-size: 11px; color: #000; margin: 0; padding: 12px; background: #fff; }\n  .sheet { max-width: 780px; margin: 0 auto; }\n  .letterhead { margin-bottom: 4px; }\n  .swoosh { display: block; width: 100%; height: 40px; }\n  .lh-main { display: flex; align-items: center; gap: 14px; padding: 4px 6px 8px; }\n  .lh-logo { width: 92px; height: auto; flex: none; }\n  .brand { font-size: 30px; font-weight: 800; letter-spacing: 0.5px; color: #0f3d9c; line-height: 1.1; }\n  .tagline { font-size: 10.5px; font-weight: 800; color: #0f3d9c; text-transform: uppercase; margin-top: 2px; }\n  .lh-address { font-size: 10px; margin-top: 6px; color: #0f3d9c; text-decoration: underline; }\n  .lh-bar { background: #0f3d9c; color: #fff; display: flex; justify-content: center; gap: 22px; padding: 6px 8px; font-size: 11px; }\n  .lh-bar span { display: inline-flex; align-items: center; gap: 6px; }\n  .lh-bar svg { width: 13px; height: 13px; }\n  .title { text-align: center; font-size: 16px; font-weight: 700; margin: 10px 0; text-decoration: underline; letter-spacing: 1px; }\n  table { width: 100%; border-collapse: collapse; }\n  .meta td { border: 1px solid #000; padding: 5px 6px; vertical-align: top; }\n  .items { margin-top: 10px; }\n  .items th, .items td { border: 1px solid #000; padding: 4px 6px; vertical-align: top; }\n  .items th { background: #e8eef9; font-weight: 700; text-align: center; }\n  .items tr { page-break-inside: avoid; }\n  .c { text-align: center; } .r { text-align: right; white-space: nowrap; } .b { font-weight: 700; }\n  .heading { font-weight: 700; text-decoration: underline; }\n  .grand td { font-weight: 700; background: #f3f3f3; }\n  .words { border: 1px solid #000; border-top: none; padding: 6px; }\n  .footer { display: flex; justify-content: flex-end; margin-top: 14px; gap: 16px; page-break-inside: avoid; }\n  .bank { line-height: 1.5; margin-top: 8px; padding-top: 6px; border-top: 1px solid #999; }\n  .sign { text-align: center; min-width: 220px; display: flex; flex-direction: column; justify-content: space-between; }\n  .sign .space { height: 60px; }\n  @media print {\n    body { padding: 0; -webkit-print-color-adjust: exact; print-color-adjust: exact; }\n    .items thead { display: table-header-group; }\n  }\n</style></head>\n<body><div class="sheet">\n  <div class="letterhead">\n    <svg class="swoosh" viewBox="0 0 800 56" preserveAspectRatio="none" aria-hidden="true">\n      <path d="M0 0 H800 V6 C610 46 260 56 0 42 Z" fill="#0f2f7f"/>\n      <path d="M0 0 H700 C570 24 260 34 0 24 Z" fill="#1f55d6"/>\n      <path d="M735 0 H800 V26 C780 12 760 5 735 0 Z" fill="#0f2f7f"/>\n    </svg>\n    <div class="lh-main">\n      <img class="lh-logo" src="http://localhost:5174/ampere-logo.png" alt="" />\n      <div>\n        <div class="brand">AMPERE ELECTRICALS</div>\n        <div class="tagline">In the business of electrical materials supply &amp; services</div>\n        <div class="lh-address">Regd. Office: Baidyanath Nagar, 1st Lane, Berhampur, Ganjam. Pin-760010</div>\n      </div>\n    </div>\n    <div class="lh-bar">\n      <span><svg viewBox="0 0 24 24" fill="#fff"><path d="M6.6 10.8c1.4 2.8 3.8 5.1 6.6 6.6l2.2-2.2c.3-.3.7-.4 1-.2 1.1.4 2.3.6 3.6.6.6 0 1 .4 1 1V20c0 .6-.4 1-1 1C10.6 21 3 13.4 3 4c0-.6.4-1 1-1h3.5c.6 0 1 .4 1 1 0 1.3.2 2.5.6 3.6.1.3 0 .7-.2 1l-2.3 2.2z"/></svg>+91 8688386229</span>\n      <span><svg viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2"><circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c3 3 3 15 0 18M12 3c-3 3-3 15 0 18"/></svg>ampereelectricals.in</span>\n      <span><svg viewBox="0 0 24 24"><rect x="2" y="5" width="20" height="14" rx="1.5" fill="#fff"/><path d="M2 7l10 7 10-7" stroke="#0f3d9c" fill="none" stroke-width="2"/></svg>info@ampereelectricals.in</span>\n    </div>\n  </div>\n\n  <div class="title">TAX INVOICE</div>\n\n  <table class="meta"><tr>\n    <td style="width:55%">\n      <div class="b">TO,</div>\n      <div class="b">KVR INFRA</div>\n      <div>HO.NO.9-544/6/31A, Shaha Bazar Road\nKalaburagi Head Post Office, SHAKE ROZA\nKalaburagi, Karnataka, \nState Name: Karnataka,</div><div>Kalaburagi, Karnataka</div><div>PIN - 585101</div>\n      <div><span class="b">GSTIN:</span> 29BOPPN7533J1Z1</div>\n      <div><span class="b">Vendor Code:</span> 28</div>\n      <div class="bank">\n        <div class="b">Bank Details</div>\n        <div>A/c Name: AMPERE ELECTRICALS</div>\n        <div>A/c No: 120014927572</div>\n        <div>Bank: Canara Bank, Berhampur Bijipur Branch</div>\n        <div>IFSC: CNRB0002839 &nbsp; MICR: 760015003</div>\n        <div>GSTIN: 21AOTPC9958A1ZW &nbsp; PAN: AOTPC9958A</div>\n      </div>\n    </td>\n    <td>\n      <div><span class="b">Invoice No:</span> AE/KI/26-27/5</div>\n      <div><span class="b">Invoice Date:</span> 08.12.2026</div>\n      <div><span class="b">Bill Period:</span> ra2</div>\n      <div><span class="b">Work Order No:</span> test</div>\n      <div><span class="b">Our GSTIN:</span> 21AOTPC9958A1ZW</div>\n    </td>\n  </tr>\n  <tr><td colspan="2"><span class="b">Project:</span> test</td></tr>\n  </table>\n\n  <table class="items">\n    <thead><tr>\n      <th style="width:7%">Sl.No</th>\n      <th>Description of Works/Services</th>\n      <th style="width:8%">Per</th>\n      <th style="width:9%">Qty</th>\n      <th style="width:13%">Unit Price</th>\n      <th style="width:15%">Total Amount</th>\n    </tr></thead>\n    <tbody>\n      <tr>\n          <td class="c">1</td>\n          <td>Electricals Erection, Testing &amp; Commissioning of Intake</td>\n          <td class="c"></td>\n          <td class="r"></td>\n          <td class="r"></td>\n          <td class="r">20,36,768.00</td>\n        </tr><tr>\n          <td class="c">2</td>\n          <td>Electricals Erection, Testing &amp; Commissioning of WTP</td>\n          <td class="c"></td>\n          <td class="r"></td>\n          <td class="r"></td>\n          <td class="r">51,78,116.00</td>\n        </tr><tr>\n          <td class="c">3</td>\n          <td>Electricals Erection, Testing &amp; Commissioning of IPS Bagri</td>\n          <td class="c"></td>\n          <td class="r"></td>\n          <td class="r"></td>\n          <td class="r">42,30,144.00</td>\n        </tr><tr>\n          <td class="c">4</td>\n          <td>Erection and commissioning of Instrumentation works</td>\n          <td class="c"></td>\n          <td class="r"></td>\n          <td class="r"></td>\n          <td class="r">25,54,916.00</td>\n        </tr>\n      <tr><td colspan="5" class="r b">Total Amount</td><td class="r b">1,39,99,944.00</td></tr>\n      <tr><td colspan="5" class="r b">IGST @ 18%</td><td class="r">25,19,989.92</td></tr>\n      <tr class="grand"><td colspan="5" class="r">Grand Total</td><td class="r">1,65,19,933.92</td></tr>\n    </tbody>\n  </table>\n  <div class="words"><span class="b">Amount in words:</span> Rupees One Crore Sixty Five Lakh Nineteen Thousand Nine Hundred Thirty Three and Ninety Two Paise Only</div>\n\n  <div class="footer">\n    <div class="sign">\n      <div class="b">For AMPERE ELECTRICALS</div>\n      <div class="space"></div>\n      <div>Authorised Signatory<br/>Berhampur, Ganjam, Odisha</div>\n    </div>\n  </div>\n</div></body></html>
10	2026-12-08 06:16:28.767782+00	admin@hrms.local	2026-12-08 06:17:12.827148+00	admin@hrms.local	12449719.80	10550610.00	Erection	4	M/S Megha Engineering &Infrastructures Ltd.	211345666677	1899109.80	2026-12-08	AE/MMEIL/26-27/4	UNPAID	\N	ra-2	test	<!DOCTYPE html>\n<html><head><meta charset="utf-8" />\n<title>Invoice AE/MMEIL/26-27/4</title>\n<style>\n  @page { size: A4; margin: 12mm; }\n  * { box-sizing: border-box; }\n  body { font-family: Arial, Helvetica, sans-serif; font-size: 11px; color: #000; margin: 0; padding: 12px; background: #fff; }\n  .sheet { max-width: 780px; margin: 0 auto; }\n  .letterhead { margin-bottom: 4px; }\n  .swoosh { display: block; width: 100%; height: 40px; }\n  .lh-main { display: flex; align-items: center; gap: 14px; padding: 4px 6px 8px; }\n  .lh-logo { width: 92px; height: auto; flex: none; }\n  .brand { font-size: 30px; font-weight: 800; letter-spacing: 0.5px; color: #0f3d9c; line-height: 1.1; }\n  .tagline { font-size: 10.5px; font-weight: 800; color: #0f3d9c; text-transform: uppercase; margin-top: 2px; }\n  .lh-address { font-size: 10px; margin-top: 6px; color: #0f3d9c; text-decoration: underline; }\n  .lh-bar { background: #0f3d9c; color: #fff; display: flex; justify-content: center; gap: 22px; padding: 6px 8px; font-size: 11px; }\n  .lh-bar span { display: inline-flex; align-items: center; gap: 6px; }\n  .lh-bar svg { width: 13px; height: 13px; }\n  .title { text-align: center; font-size: 16px; font-weight: 700; margin: 10px 0; text-decoration: underline; letter-spacing: 1px; }\n  table { width: 100%; border-collapse: collapse; }\n  .meta td { border: 1px solid #000; padding: 5px 6px; vertical-align: top; }\n  .items { margin-top: 10px; }\n  .items th, .items td { border: 1px solid #000; padding: 4px 6px; vertical-align: top; }\n  .items th { background: #e8eef9; font-weight: 700; text-align: center; }\n  .items tr { page-break-inside: avoid; }\n  .c { text-align: center; } .r { text-align: right; white-space: nowrap; } .b { font-weight: 700; }\n  .heading { font-weight: 700; text-decoration: underline; }\n  .grand td { font-weight: 700; background: #f3f3f3; }\n  .words { border: 1px solid #000; border-top: none; padding: 6px; }\n  .footer { display: flex; justify-content: flex-end; margin-top: 14px; gap: 16px; page-break-inside: avoid; }\n  .bank { line-height: 1.5; margin-top: 8px; padding-top: 6px; border-top: 1px solid #999; }\n  .sign { text-align: center; min-width: 220px; display: flex; flex-direction: column; justify-content: space-between; }\n  .sign .space { height: 60px; }\n  @media print {\n    body { padding: 0; -webkit-print-color-adjust: exact; print-color-adjust: exact; }\n    .items thead { display: table-header-group; }\n  }\n</style></head>\n<body><div class="sheet">\n  <div class="letterhead">\n    <svg class="swoosh" viewBox="0 0 800 56" preserveAspectRatio="none" aria-hidden="true">\n      <path d="M0 0 H800 V6 C610 46 260 56 0 42 Z" fill="#0f2f7f"/>\n      <path d="M0 0 H700 C570 24 260 34 0 24 Z" fill="#1f55d6"/>\n      <path d="M735 0 H800 V26 C780 12 760 5 735 0 Z" fill="#0f2f7f"/>\n    </svg>\n    <div class="lh-main">\n      <img class="lh-logo" src="http://localhost:5174/ampere-logo.png" alt="" />\n      <div>\n        <div class="brand">AMPERE ELECTRICALS</div>\n        <div class="tagline">In the business of electrical materials supply &amp; services</div>\n        <div class="lh-address">Regd. Office: Baidyanath Nagar, 1st Lane, Berhampur, Ganjam. Pin-760010</div>\n      </div>\n    </div>\n    <div class="lh-bar">\n      <span><svg viewBox="0 0 24 24" fill="#fff"><path d="M6.6 10.8c1.4 2.8 3.8 5.1 6.6 6.6l2.2-2.2c.3-.3.7-.4 1-.2 1.1.4 2.3.6 3.6.6.6 0 1 .4 1 1V20c0 .6-.4 1-1 1C10.6 21 3 13.4 3 4c0-.6.4-1 1-1h3.5c.6 0 1 .4 1 1 0 1.3.2 2.5.6 3.6.1.3 0 .7-.2 1l-2.3 2.2z"/></svg>+91 8688386229</span>\n      <span><svg viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2"><circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c3 3 3 15 0 18M12 3c-3 3-3 15 0 18"/></svg>ampereelectricals.in</span>\n      <span><svg viewBox="0 0 24 24"><rect x="2" y="5" width="20" height="14" rx="1.5" fill="#fff"/><path d="M2 7l10 7 10-7" stroke="#0f3d9c" fill="none" stroke-width="2"/></svg>info@ampereelectricals.in</span>\n    </div>\n  </div>\n\n  <div class="title">TAX INVOICE</div>\n\n  <table class="meta"><tr>\n    <td style="width:55%">\n      <div class="b">TO,</div>\n      <div class="b">M/S Megha Engineering &amp;Infrastructures Ltd.</div>\n      <div>M/S Megha Engineering &amp;Infrastructures Ltd.  Floor, Plot- 297, Nigam house oppsite to Madhuban kalyan mandap , saheed nagar , Bhubaneswar , odisha- 751002</div><div>Bhubaneswar, odisha</div><div>PIN - 585101</div>\n      \n      <div><span class="b">Vendor Code:</span> 28</div>\n      <div class="bank">\n        <div class="b">Bank Details</div>\n        <div>A/c Name: AMPERE ELECTRICALS</div>\n        <div>A/c No: 120014927572</div>\n        <div>Bank: Canara Bank, Berhampur Bijipur Branch</div>\n        <div>IFSC: CNRB0002839 &nbsp; MICR: 760015003</div>\n        <div>GSTIN: 21AOTPC9958A1ZW &nbsp; PAN: AOTPC9958A</div>\n      </div>\n    </td>\n    <td>\n      <div><span class="b">Invoice No:</span> AE/MMEIL/26-27/4</div>\n      <div><span class="b">Invoice Date:</span> 08.12.2026</div>\n      <div><span class="b">Bill Period:</span> ra-2</div>\n      <div><span class="b">Work Order No:</span> test</div>\n      <div><span class="b">Our GSTIN:</span> 21AOTPC9958A1ZW</div>\n    </td>\n  </tr>\n  \n  </table>\n\n  <table class="items">\n    <thead><tr>\n      <th style="width:7%">Sl.No</th>\n      <th>Description of Works/Services</th>\n      <th style="width:8%">Per</th>\n      <th style="width:9%">Qty</th>\n      <th style="width:13%">Unit Price</th>\n      <th style="width:15%">Total Amount</th>\n    </tr></thead>\n    <tbody>\n      <tr><td class="c">2</td><td class="heading">HT  Cable Laying &amp; Termination (From Client&#39;s 2Pole to WTP sub station 2 Pole Structure)</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes supply, transportation of cables from store to site, laying (as per approved drawing/doc), termination, testing &amp; commissioning etc. Testing  includes IR, Hi-pot and other test required for complete  the work shall be carried out by the sub-contractor.   All consumable, cable tags, ties, ferrules, route marker and insulation tape /testing instruments shall be in the scope of sub-contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">2.1</td>\n          <td>Laying of 33 KV(UE), 3Cx240 sqmm HT XLPE cables as per approved drawing</td>\n          <td class="c">M</td>\n          <td class="r">50</td>\n          <td class="r">200.00</td>\n          <td class="r">10,000.00</td>\n        </tr><tr>\n          <td class="c">2.2</td>\n          <td>Jointing /Termination of 33KV(UE), 3Cx240sqmm HT XLPE cable using outdoor terminatoin kit (For Client&#39;s 2Pole to WTP sub station 2 Pole Structure)</td>\n          <td class="c">Cable End</td>\n          <td class="r">2</td>\n          <td class="r">2,500.00</td>\n          <td class="r">5,000.00</td>\n        </tr><tr><td class="c">4</td><td class="heading">HT  Cable Laying &amp; Termination</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation of cables from store to site, laying (as per approved drawing/doc), termination, testing &amp; commissioning etc. Testing  includes IR, Hi-pot and other test required for complete  the work shall be carried out by the electrical contractor.   All consumable, cable tags, ties, ferrules, route marker and insulation tape /testing instruments shall be in the scope of electrical contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">4.1</td>\n          <td>Laying of 33 KV(UE), 3Cx240 sq.mm HT XLPE cables as per approved drawing</td>\n          <td class="c">M</td>\n          <td class="r">792</td>\n          <td class="r">160.00</td>\n          <td class="r">1,26,720.00</td>\n        </tr><tr>\n          <td class="c">4.2</td>\n          <td>Termination of 33KV(UE), 3Cx240 sq.mm HT XLPE cable using indoor and outdoor terminatoin kit</td>\n          <td class="c">Cable End</td>\n          <td class="r">12</td>\n          <td class="r">2,500.00</td>\n          <td class="r">30,000.00</td>\n        </tr><tr>\n          <td class="c">4.3</td>\n          <td>Laying of 3.3 KV(UE), 3Cx240 sq.mm HT XLPE cables as per approved drawing</td>\n          <td class="c">M</td>\n          <td class="r">3,050</td>\n          <td class="r">160.00</td>\n          <td class="r">4,88,000.00</td>\n        </tr><tr>\n          <td class="c">4.4</td>\n          <td>Termination of 3.3KV(UE), 3Cx240 sq.mm HT XLPE cable using indoor and outdoor terminatoin kit</td>\n          <td class="c">Cable End</td>\n          <td class="r">82</td>\n          <td class="r">2,500.00</td>\n          <td class="r">2,05,000.00</td>\n        </tr><tr><td class="c">5</td><td class="heading">33 KV, 630 Amps Indoor VCB Panel</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation of VCB panel  from store to site, fabrication of steel structure, erection, earthing, IR/HV testing, and commissioning of VCB panel. All testing with equipments shall be in scope of El. contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">5.1</td>\n          <td>33 KV,630 Amps, VCB panel (2I/C+1B/C+4O/G) 630A  indoor type with Al busbar as per approved SLD.</td>\n          <td class="c">Set</td>\n          <td class="r">1</td>\n          <td class="r">20,000.00</td>\n          <td class="r">20,000.00</td>\n        </tr><tr><td class="c">6</td><td class="heading">3.3 KV, 1600 Amps Indoor VCB Panel</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation of VCB panel  from store to site, fabrication of steel structure, erection, earthing, IR/HV testing, and commissioning of VCB panel. All testing with equipments shall be in scope of El. contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">6.1</td>\n          <td>3.3 KV,1600 Amps, VCB panel (2I/C+1B/C) and 630A, 6O/G  indoor type with Al busbar as per approved SLD.</td>\n          <td class="c">Set</td>\n          <td class="r">1</td>\n          <td class="r">20,000.00</td>\n          <td class="r">20,000.00</td>\n        </tr><tr><td class="c">7</td><td class="heading">Power Transformer</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation of transformer with accessories   from store to transformer yard, erection, earthing, testing and commissioning complete. All testing equipments  required shall be in scope of sub-contractor for completion of site.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">7.1</td>\n          <td>33/0.433KV, 400KVA, ONAN, Vector group: Dyn11 outdoor transformer with all required accessories.</td>\n          <td class="c">Nos.</td>\n          <td class="r">2</td>\n          <td class="r">30,000.00</td>\n          <td class="r">60,000.00</td>\n        </tr><tr>\n          <td class="c">7.1</td>\n          <td>33/3.3KV, 8000KVA, ONAN, Vector group: Dyn11 outdoor transformer with OLTC &amp; RTCC Panel and 1000A NGR panel</td>\n          <td class="c">Sets</td>\n          <td class="r">2</td>\n          <td class="r">1,00,000.00</td>\n          <td class="r">2,00,000.00</td>\n        </tr><tr><td class="c">9</td><td class="heading">MV/ LT Panels</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope Includes transportation of 3300/415V AC, 3P, 4W, 50 Hz LT panels from store to site, fabrication of steel structure, installation, earthing, testing and commissioning. Consumable materials such as insulation tape, cable ties, clamps etc. and testing equipments for commissioning of MV/LT panels shall be in the scope of electrical contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">9.1</td>\n          <td>HT Capacitor Bank Panel (460KVAR,3.3KV) (As per approved Drawing)</td>\n          <td class="c">Nos.</td>\n          <td class="r">6</td>\n          <td class="r">15,000.00</td>\n          <td class="r">90,000.00</td>\n        </tr><tr>\n          <td class="c">9.2</td>\n          <td>FCMA Starter Panel(1100KW,3.3KV) (As per approved Drawing)</td>\n          <td class="c">Nos.</td>\n          <td class="r">6</td>\n          <td class="r">15,000.00</td>\n          <td class="r">90,000.00</td>\n        </tr><tr>\n          <td class="c">9.3</td>\n          <td>Main LT Panel (As per approved Drawing)</td>\n          <td class="c">No.</td>\n          <td class="r">1</td>\n          <td class="r">28,000.00</td>\n          <td class="r">28,000.00</td>\n        </tr><tr>\n          <td class="c">9.4</td>\n          <td>APFC Panel 120KVAR (As per approved Drawing)</td>\n          <td class="c">No.</td>\n          <td class="r">1</td>\n          <td class="r">12,000.00</td>\n          <td class="r">12,000.00</td>\n        </tr><tr>\n          <td class="c">9.5</td>\n          <td>PDB Panel (As per approved Drawing)</td>\n          <td class="c">No.</td>\n          <td class="r">1</td>\n          <td class="r">12,000.00</td>\n          <td class="r">12,000.00</td>\n        </tr><tr><td class="c">10</td><td class="heading">LT Cables (1.1KV Grade)</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation from store to site, length measurement, laying on cable tray/ in soil (buried) trench with excavation and backfilling(with materials), testing &amp; commissioning  complete. All consumables, cable tags, ties, ferrules and insulation tape etc. shall be in the scope of sub-contractor (free of cost).</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">10.1</td>\n          <td>3.5C x 150 sqmm,stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">m</td>\n          <td class="r">2,233</td>\n          <td class="r">100.00</td>\n          <td class="r">2,23,300.00</td>\n        </tr><tr>\n          <td class="c">10.2</td>\n          <td>3.5C x 25 sqmm, stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">m</td>\n          <td class="r">2,107</td>\n          <td class="r">50.00</td>\n          <td class="r">1,05,350.00</td>\n        </tr><tr>\n          <td class="c">10.3</td>\n          <td>3C x 4 sqmm, stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">m</td>\n          <td class="r">9,661</td>\n          <td class="r">30.00</td>\n          <td class="r">2,89,830.00</td>\n        </tr><tr>\n          <td class="c">10.4</td>\n          <td>4C x 10 sqmm, stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">m</td>\n          <td class="r">5,130</td>\n          <td class="r">60.00</td>\n          <td class="r">3,07,800.00</td>\n        </tr><tr>\n          <td class="c">10.5</td>\n          <td>4C X 2.5 sqmm ,Cu stranded Conductor, XLPE/PVC Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">m</td>\n          <td class="r">6,254</td>\n          <td class="r">30.00</td>\n          <td class="r">1,87,620.00</td>\n        </tr><tr><td class="c">11</td><td class="heading">Glanding &amp; termination of above cable ends using double compression Ni plated  brass cable glands &amp; AL/Copper lugs of 1.1 KV grade of LT Cables</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">11.1</td>\n          <td>3.5C x 150 sqmm,stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">No. of end</td>\n          <td class="r">42</td>\n          <td class="r">300.00</td>\n          <td class="r">12,600.00</td>\n        </tr><tr>\n          <td class="c">11.2</td>\n          <td>3.5C x 25 sqmm, stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">No. of end</td>\n          <td class="r">44</td>\n          <td class="r">150.00</td>\n          <td class="r">6,600.00</td>\n        </tr><tr>\n          <td class="c">11.3</td>\n          <td>3C x 4 sqmm, stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">No. of end</td>\n          <td class="r">364</td>\n          <td class="r">50.00</td>\n          <td class="r">18,200.00</td>\n        </tr><tr>\n          <td class="c">11.4</td>\n          <td>4C x 10 sqmm, stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">No. of end</td>\n          <td class="r">188</td>\n          <td class="r">70.00</td>\n          <td class="r">13,160.00</td>\n        </tr><tr>\n          <td class="c">11.5</td>\n          <td>4C X 2.5 sqmm ,Cu stranded Conductor, XLPE/PVC Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">No. of end</td>\n          <td class="r">140</td>\n          <td class="r">30.00</td>\n          <td class="r">4,200.00</td>\n        </tr><tr><td class="c">12</td><td class="heading">Cable Trays</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes GI cable Trays shifting from store to site and erection work. Consumables, i.e. welding rods, zinc primer, paint  and tools as required shall be in the scope of sub-contractor. Scope also includes fabrication of supporting structural &amp; insert plates required for erection of different type cable trays. After welding, joint shall be treated with 2 layers of primer &amp; 1 layer of paint.  Any other related work required for completion shall be carried out by the sub-contractor(Electrical).</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">12.1</td>\n          <td>600(W) x 62.5(H) GI Ladder type, 2mm thick</td>\n          <td class="c">m</td>\n          <td class="r">350</td>\n          <td class="r">200.00</td>\n          <td class="r">70,000.00</td>\n        </tr><tr>\n          <td class="c">12.2</td>\n          <td>450(W) x 62.5(H) GI Perforated type, 2mm thick</td>\n          <td class="c">m</td>\n          <td class="r">75</td>\n          <td class="r">180.00</td>\n          <td class="r">13,500.00</td>\n        </tr><tr>\n          <td class="c">12.3</td>\n          <td>450(W) x 62.5(H) GI Ladder type, 2mm thick</td>\n          <td class="c">m</td>\n          <td class="r">200</td>\n          <td class="r">180.00</td>\n          <td class="r">36,000.00</td>\n        </tr><tr>\n          <td class="c">12.4</td>\n          <td>300(W) x 62.5(H) GI Perforated type, 2mm thick</td>\n          <td class="c">m</td>\n          <td class="r">450</td>\n          <td class="r">170.00</td>\n          <td class="r">76,500.00</td>\n        </tr><tr>\n          <td class="c">12.5</td>\n          <td>150(W) x 50(H) GI Perforated type, 1.6mm thick</td>\n          <td class="c">m</td>\n          <td class="r">150</td>\n          <td class="r">155.00</td>\n          <td class="r">23,250.00</td>\n        </tr><tr>\n          <td class="c">12.6</td>\n          <td>100(W) x 50(H) GI Perforated type, 1.6mm thick</td>\n          <td class="c">m</td>\n          <td class="r">300</td>\n          <td class="r">130.00</td>\n          <td class="r">39,000.00</td>\n        </tr><tr>\n          <td class="c">12.7</td>\n          <td>100(W) x 50(H) GI Perforated type, 1.6mm thick (For RTU)</td>\n          <td class="c">m</td>\n          <td class="r">700</td>\n          <td class="r">130.00</td>\n          <td class="r">91,000.00</td>\n        </tr><tr>\n          <td class="c">12.8</td>\n          <td>Coupler Plate 3mm Thick. with GI nut bolt and double washer for above cable trays (Part of above cable trays)</td>\n          <td class="c">Lot</td>\n          <td class="r">1</td>\n          <td class="r">2,400.00</td>\n          <td class="r">2,400.00</td>\n        </tr><tr><td class="c"></td><td class="heading">Strucural Materials - Angles, channels etc as per approved drawing</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">12.9</td>\n          <td>ISMC 100(L)X50(W)X5(TH)mm</td>\n          <td class="c">m</td>\n          <td class="r">200</td>\n          <td class="r">70.00</td>\n          <td class="r">14,000.00</td>\n        </tr><tr>\n          <td class="c">12.1</td>\n          <td>ISMC 75x40x5 mm</td>\n          <td class="c">m</td>\n          <td class="r">100</td>\n          <td class="r">50.00</td>\n          <td class="r">5,000.00</td>\n        </tr><tr>\n          <td class="c">12.11</td>\n          <td>ISA 50x50x6 mm</td>\n          <td class="c">m</td>\n          <td class="r">550</td>\n          <td class="r">40.00</td>\n          <td class="r">22,000.00</td>\n        </tr><tr><td class="c">13</td><td class="heading">Chequered Plate</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">13.1</td>\n          <td>Shifting and fixing of chequered plate 6 mm thick. conforming to IS:3502 (2009) and IS:2062 grade on cable trench as per approved drawing</td>\n          <td class="c">Sq m</td>\n          <td class="r">100</td>\n          <td class="r">40.00</td>\n          <td class="r">4,000.00</td>\n        </tr><tr><td class="c">14</td><td class="heading">PVC / Hume Pipes</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation of pipes from store to site, fixing, excavation &amp; backfilling with required accessories to complete the work  as per approved drawing / Documents.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">14.1</td>\n          <td>150 Φ PVC Pipe, PN10 rating</td>\n          <td class="c">m</td>\n          <td class="r">80</td>\n          <td class="r">50.00</td>\n          <td class="r">4,000.00</td>\n        </tr><tr>\n          <td class="c">14.2</td>\n          <td>100Φ PVC Pipe, PN 10 rating</td>\n          <td class="c">m</td>\n          <td class="r">20</td>\n          <td class="r">30.00</td>\n          <td class="r">600.00</td>\n        </tr><tr>\n          <td class="c">14.3</td>\n          <td>300Φ NP2 Class RCC Pipe with Spigot &amp; Socketing</td>\n          <td class="c">m</td>\n          <td class="r">35</td>\n          <td class="r">90.00</td>\n          <td class="r">3,150.00</td>\n        </tr><tr>\n          <td class="c">14.4</td>\n          <td>125 dia, Class B GI Pipe</td>\n          <td class="c">m</td>\n          <td class="r">10</td>\n          <td class="r">40.00</td>\n          <td class="r">400.00</td>\n        </tr><tr>\n          <td class="c">14.5</td>\n          <td>Insert Plate fixing with Anchor Bolt 10mm, 75mm long, Bolt type</td>\n          <td class="c">Lot</td>\n          <td class="r">1</td>\n          <td class="r">4,000.00</td>\n          <td class="r">4,000.00</td>\n        </tr><tr><td class="c">15</td><td class="heading">EARTHING SYSTEM</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">The Scope includes transportation of  Earthing material &amp; Accessories, excavation &amp; construction of earth pits and brick/RCC walled earthing chamber as per drawing,  erection (Excavation &amp; Backfilling 600mm below ground), testing as per IS:3043 and commissioning. Consumables such as welding rods, zinc primer &amp; paint as required shall be in scope of sub-contractor (Electrical).  After welding, joint shall be treated with 2 layers of primer &amp; 1 layer of epoxy paint. Testing of earthing system shall be carried out by the sub-contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">15.1</td>\n          <td>GI Plate (600x600x6)mm Earthing Pit with 7mt. 50x6 GI strip, 3mt.,40mm GI Pipe, Earthing Chamber &amp; CI Cover (300x300)mm fixing complete in all respects (As per approved earthing Layout drawing)</td>\n          <td class="c">Set</td>\n          <td class="r">26</td>\n          <td class="r">4,500.00</td>\n          <td class="r">1,17,000.00</td>\n        </tr><tr>\n          <td class="c">15.2</td>\n          <td>Laying of Earthing strip GI 50x6 mm</td>\n          <td class="c">m</td>\n          <td class="r">873</td>\n          <td class="r">40.00</td>\n          <td class="r">34,920.00</td>\n        </tr><tr>\n          <td class="c">15.3</td>\n          <td>Laying of Earthing strip GI 32x6 mm</td>\n          <td class="c">m</td>\n          <td class="r">200</td>\n          <td class="r">30.00</td>\n          <td class="r">6,000.00</td>\n        </tr><tr>\n          <td class="c">15.4</td>\n          <td>Laying of Earthing strip GI 25x3 mm</td>\n          <td class="c">m</td>\n          <td class="r">2,400</td>\n          <td class="r">25.00</td>\n          <td class="r">60,000.00</td>\n        </tr><tr>\n          <td class="c">15.5</td>\n          <td>Laying of 8 SWG GI Wire</td>\n          <td class="c">m</td>\n          <td class="r">500</td>\n          <td class="r">15.00</td>\n          <td class="r">7,500.00</td>\n        </tr><tr><td class="c"></td><td class="heading">LIGHTNING PROTECTION SYSTEM</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">15.6</td>\n          <td>GI Plate (600x600x6)mm Earthing Pit with 7mt. 50x6 GI strip, 3.5mt.,40mm GI Pipe, Earthing Chamber &amp; CI Cover (300x300)mm fixing complete in all respects (As per approved earthing Layout drawing)(LIGHTNING PROTECTION SYSTEM)</td>\n          <td class="c">Set</td>\n          <td class="r">12</td>\n          <td class="r">4,500.00</td>\n          <td class="r">54,000.00</td>\n        </tr><tr>\n          <td class="c">15.7</td>\n          <td>Laying of Earthing strip GI 50x6 mm</td>\n          <td class="c">m</td>\n          <td class="r">36</td>\n          <td class="r">40.00</td>\n          <td class="r">1,440.00</td>\n        </tr><tr>\n          <td class="c">15.8</td>\n          <td>Laying of Earthing strip GI 25x5 mm</td>\n          <td class="c">m</td>\n          <td class="r">375</td>\n          <td class="r">25.00</td>\n          <td class="r">9,375.00</td>\n        </tr><tr>\n          <td class="c">15.9</td>\n          <td>Laying of 8 SWG GI Wire</td>\n          <td class="c">m</td>\n          <td class="r">200</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">15.9</td>\n          <td>Installetion of Air Terminals - Solid hot dip galvanised 25 mm dia., 2000 mm height rod with spikes / finials at top as per approved drawing, base plate with 4 nos.,10 mm dia. Holes and 2 no. terminals for bolting down earthing strip/conductor as per attached drawing.</td>\n          <td class="c">Nos.</td>\n          <td class="r">12</td>\n          <td class="r">1,000.00</td>\n          <td class="r">12,000.00</td>\n        </tr><tr>\n          <td class="c">15.1</td>\n          <td>Installation of Test link between down conductor &amp; earth pit-Test Link with 16 SWG GS enclosure as per attached drawing and as per IEC 62561-1.</td>\n          <td class="c">Nos.</td>\n          <td class="r">12</td>\n          <td class="r">500.00</td>\n          <td class="r">6,000.00</td>\n        </tr><tr>\n          <td class="c">15.11</td>\n          <td>1CX70 sqmm AL Cable Laying and termination</td>\n          <td class="c">m</td>\n          <td class="r">100</td>\n          <td class="r">200.00</td>\n          <td class="r">20,000.00</td>\n        </tr><tr><td class="c"></td><td class="heading">G.I. EARTHING SYSTEM (FOR 34 NOS. RTU SYSTEM)</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">15.12</td>\n          <td>GI Plate (600x600x6)mm Earthing Pit with 7mt. 50x6 GI strip, 3mt.,20mm GI Pipe, Earthing Chamber &amp; CI Cover (300x300)mm fixing complete in all respects (As per approved earthing Layout drawing)</td>\n          <td class="c">Set</td>\n          <td class="r">34</td>\n          <td class="r">4,500.00</td>\n          <td class="r">1,53,000.00</td>\n        </tr><tr>\n          <td class="c">15.13</td>\n          <td>Laying of Earthing strip GI 25x3 mm</td>\n          <td class="c">m</td>\n          <td class="r">680</td>\n          <td class="r">25.00</td>\n          <td class="r">17,000.00</td>\n        </tr><tr>\n          <td class="c">15.14</td>\n          <td>Laying of 8 SWG GI Wire</td>\n          <td class="c">m</td>\n          <td class="r">340</td>\n          <td class="r">15.00</td>\n          <td class="r">5,100.00</td>\n        </tr><tr><td class="c">16</td><td class="heading">Scope includes earthing material shifting from store to site, installation of earth pits, earthing strip/cable laying, termination, earth resistance testing and commissioning of CU earthing system as per approved earthing layout &amp; MR.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">16.1</td>\n          <td>600 x 600 x 3mm Thick Cu. Plate Earthing complet with eahing chamber(As per approved earthing layout drawing)</td>\n          <td class="c">Set</td>\n          <td class="r">28</td>\n          <td class="r">4,500.00</td>\n          <td class="r">1,26,000.00</td>\n        </tr><tr>\n          <td class="c">16.2</td>\n          <td>Laying of Cu. 32x6 Electrolytic grade strip</td>\n          <td class="c">M</td>\n          <td class="r">466</td>\n          <td class="r">30.00</td>\n          <td class="r">13,980.00</td>\n        </tr><tr>\n          <td class="c">16.3</td>\n          <td>Laying of Cu. 50x6 Electrolytic grade strip</td>\n          <td class="c">M</td>\n          <td class="r">350</td>\n          <td class="r">40.00</td>\n          <td class="r">14,000.00</td>\n        </tr><tr>\n          <td class="c">16.4</td>\n          <td>25 Sq.mm, Single core, PVC insulated Cu. Flexible earthing cable. (Green Colour)</td>\n          <td class="c">M</td>\n          <td class="r">30</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">16.5</td>\n          <td>Laying of 25 Sq.mm, Single core, PVC insulated Cu. Flexible earthing cable. (Green Colour)</td>\n          <td class="c">M</td>\n          <td class="r">90</td>\n          <td class="r">60.00</td>\n          <td class="r">5,400.00</td>\n        </tr><tr>\n          <td class="c">16.6</td>\n          <td>Laying of 2.5 Sq.mm, Single core, PVC insulated Cu. Flexible earthing cable. (Green Colour)</td>\n          <td class="c">M</td>\n          <td class="r">90</td>\n          <td class="r">30.00</td>\n          <td class="r">2,700.00</td>\n        </tr><tr><td class="c">17</td><td class="heading">Indoor &amp; Outdoor Lighting system</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation of luminaires from store to site, installation on wall /  hanging by conduit as required, wiring, testing and commissioning as per approved lighting layout. Supply of conduit for hanging fixtures &amp; its accessories if required shall be in the scope of sub-contractor. Testing instruments/tools, insulation tape  etc. as required shall be in the scope of sub-contractor.  Any other test such as lux level measurement required for completion of lighting system shall be carried out by the sub-contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">17.1</td>\n          <td>40W LED light fitting ; Cat. Ref. Bajaj F190538 BCLAB SP 44L LED CW PC SD or Eq.</td>\n          <td class="c">Nos.</td>\n          <td class="r">83</td>\n          <td class="r">300.00</td>\n          <td class="r">24,900.00</td>\n        </tr><tr>\n          <td class="c">17.2</td>\n          <td>80W LED mediumbay light fitting;  Cat. Ref. Bajaj H220607 Optibay 80W WH NB PC SD or Eq..</td>\n          <td class="c">Nos.</td>\n          <td class="r">42</td>\n          <td class="r">350.00</td>\n          <td class="r">14,700.00</td>\n        </tr><tr>\n          <td class="c">17.3</td>\n          <td>HPSV tubular lamp normal output  (1X400Watt) or Eq. LED Fitting (Fitting for 0.9M Bracket)</td>\n          <td class="c">Nos.</td>\n          <td class="r">24</td>\n          <td class="r">500.00</td>\n          <td class="r">12,000.00</td>\n        </tr><tr>\n          <td class="c">17.4</td>\n          <td>1 X 250 Watt or Eq. LED Fitting.(Fitting for 25M High Mast)</td>\n          <td class="c">Nos.</td>\n          <td class="r">48</td>\n          <td class="r">800.00</td>\n          <td class="r">38,400.00</td>\n        </tr><tr>\n          <td class="c">17.5</td>\n          <td>LED street light fixture 60 Watt.(Fitting for swaged tubular pole)</td>\n          <td class="c">Nos.</td>\n          <td class="r">87</td>\n          <td class="r">600.00</td>\n          <td class="r">52,200.00</td>\n        </tr><tr>\n          <td class="c">17.6</td>\n          <td>LED street light fixture 80-90 watt (Fitting For Octagonal pole )</td>\n          <td class="c">Nos.</td>\n          <td class="r">50</td>\n          <td class="r">800.00</td>\n          <td class="r">40,000.00</td>\n        </tr><tr>\n          <td class="c">17.6</td>\n          <td>1x18W (CFL), Gate light fixture suitable for out door installation with lamp, Cat Ref. CFPT18 or equiv. LED fitting</td>\n          <td class="c">Nos.</td>\n          <td class="r">4</td>\n          <td class="r">600.00</td>\n          <td class="r">2,400.00</td>\n        </tr><tr>\n          <td class="c">17.7</td>\n          <td>Portable 11W Emergency Light with in-built battery of 3 hrs. back-up</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">17.8</td>\n          <td>Warning light with lamp RED colour,  Cat Ref. BG AV 302 LED or Equiv.</td>\n          <td class="c">Nos.</td>\n          <td class="r">4</td>\n          <td class="r">250.00</td>\n          <td class="r">1,000.00</td>\n        </tr><tr>\n          <td class="c">11.8</td>\n          <td>1 x 250W HPSV, Street light fixture with lamp (Suitable for outdoor installation on pole) (CAT.BGEST 250 SV WN PDC IP66 WOB or Equiv. LED fitting)</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">11.9</td>\n          <td>1 x 70W HPSV, Street light fixture with lamp :  (Suitable for outdoor installation on pole) CAT.BGEST 70 SV FG SHN IP66 WOB OR EQUIV LED fitting)</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">11.1</td>\n          <td>11W Bulkhead (Suitable for out door installation)</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr><td class="c">18</td><td class="heading">Installation testing and commissioning of following electrical equipments</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation  from store to site, installation  as required, wiring, testing and commissioning as per approved layout. Any accessories if required shall be in the scope of sub-contractor. Testing instruments/tools, insulation tape  etc. as per requirement shall be in the scope of sub-contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">18.1</td>\n          <td>Exhaust fan,225 mm sweep with louvers</td>\n          <td class="c">Nos.</td>\n          <td class="r">2</td>\n          <td class="r">800.00</td>\n          <td class="r">1,600.00</td>\n        </tr><tr>\n          <td class="c">18.2</td>\n          <td>Exhaust fan,450 mm sweep with louvers</td>\n          <td class="c">Nos.</td>\n          <td class="r">18</td>\n          <td class="r">800.00</td>\n          <td class="r">14,400.00</td>\n        </tr><tr>\n          <td class="c">18.3</td>\n          <td>Ceiling fan, 1200 mm sweep</td>\n          <td class="c">Nos.</td>\n          <td class="r">5</td>\n          <td class="r">400.00</td>\n          <td class="r">2,000.00</td>\n        </tr><tr>\n          <td class="c">18.4</td>\n          <td>Wall mounting  Fan, 400 mm Sweep, 240VAC</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">18.5</td>\n          <td>63A, 415 V, 3 phase, 4 pin, metal Clad-Plug &amp; Sockets with MCB and earthing contact, Welding receptacle wall/column mounted type as per MR</td>\n          <td class="c">No.</td>\n          <td class="r">1</td>\n          <td class="r">960.00</td>\n          <td class="r">960.00</td>\n        </tr><tr>\n          <td class="c">18.6</td>\n          <td>2 Ton Air Conditioner with required tubing and fittings as per MR</td>\n          <td class="c">No.</td>\n          <td class="r">2</td>\n          <td class="r">2,000.00</td>\n          <td class="r">4,000.00</td>\n        </tr><tr>\n          <td class="c">18.7</td>\n          <td>Industrial metal Clad 32A Plug &amp; Socket with 20A MCB for AC as per MR</td>\n          <td class="c">No.</td>\n          <td class="r">2</td>\n          <td class="r">250.00</td>\n          <td class="r">500.00</td>\n        </tr><tr>\n          <td class="c">18.8</td>\n          <td>Door Bell</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r">100.00</td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">18.9</td>\n          <td>4 Way TPN DB double door with ELCB &amp; MCBs as per MR</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r">500.00</td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">18.1</td>\n          <td>6 Way TPN DB double door with ELCB &amp; MCBs as per MR</td>\n          <td class="c">Nos.</td>\n          <td class="r">2</td>\n          <td class="r">500.00</td>\n          <td class="r">1,000.00</td>\n        </tr><tr>\n          <td class="c">18.11</td>\n          <td>8 Way TPN DB double door with RCCB &amp; mCBs</td>\n          <td class="c">No.</td>\n          <td class="r">0</td>\n          <td class="r">500.00</td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">18.12</td>\n          <td>8 Way TPN DB double door with ELCB &amp; MCBs as per MR</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r">500.00</td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">18.13</td>\n          <td>Modular type switch board with switch and socket etc. (as per approved lighting layout drawing and MR)</td>\n          <td class="c">Nos.</td>\n          <td class="r">13</td>\n          <td class="r">250.00</td>\n          <td class="r">3,250.00</td>\n        </tr><tr>\n          <td class="c">18.14</td>\n          <td>Modular type switch board with 5/15A switch.and socket as per MR</td>\n          <td class="c">Nos.</td>\n          <td class="r">6</td>\n          <td class="r">250.00</td>\n          <td class="r">1,500.00</td>\n        </tr><tr><td class="c">19</td><td class="heading">LIGHTING POLE</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes shifting from store to site, installation, testing,  excavation, concreting &amp; backfilling and commissioning (as per approved layout).  All consumable supply such as clamps nut bolts etc. shall be included in the scope of sub-contractor i.e. all civil work with materials (As per approved drawing)</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">19.1</td>\n          <td>High mast lighting  system  (as  per  CP3-TRT/1996  of  ILE,  UK) consisting  of  totally  hot  dip  galvanised  by  single dipped method high mast, lantern carriage suitable for up to 12 nos  luminaries,  mast  head  assembly,  two  nos  aviation obstruction neon lights, double drum type self sustaining winch,  integral  power  tool(  winch  motor  with  control circuit) hot dipped galvanised heavy duty pipe lightening finial,  suitable  ropes  and  CC  foundation    of  M-15  grade complete as required. The mast is constructed from mild steel  plates  (as  per  BS-EN  10025)  cut  and  folded  to form a polygonal section, telescopic jointed and welding as per BS 5135. The complete work shall be supervised and  certified  by  the  manufacturers  for  satisfactory supply,  erection,  testing  and commissioning  of  high mast.  with  all  accessories,  which  also  includs  internal electrical  cable  and  panel  with  foundation. 25 Mtr Hm (in 2 section)</td>\n          <td class="c">Nos.</td>\n          <td class="r">4</td>\n          <td class="r">40,000.00</td>\n          <td class="r">1,60,000.00</td>\n        </tr><tr>\n          <td class="c">19.2</td>\n          <td>Octagonal  pole  with inbuilt JB (10A-8 terminals+6A-MCB+N/L)of  following length  and dimension  as per table-3 with  base  plate  on the  cement  concrete  foundation with  the  help  of  anchor  bolts  of  grade  6.8  (IS 1367  P  III  ).  The  pole  shall  be  made  of  S-355JO  grade steel  sheet  ,  folded  lengthwise  to obtained  Octagonal shape,  having  single  longitudinal  seam  weld  and  hot dipped  galvanised  internally  &amp;  externally  in  accordance with  IS  2629.  The  pole  shall have  a  weatherproof  flush door  and  locking  arrangements.  The  complete  work shall  be  supervised  and  certified  by  the  manufacturers for  satisfactory  supply of 8 meter height + Fixing  of  hot  dipped  galvanised Overhang (60 X 3.25 mm) with cap (250 x 137.9 x 4.05 mm) over the poles                (Single arm overhang )</td>\n          <td class="c">Nos.</td>\n          <td class="r">50</td>\n          <td class="r">7,500.00</td>\n          <td class="r">3,75,000.00</td>\n        </tr><tr>\n          <td class="c">19.3</td>\n          <td>7.5 Meter long, steel tubular poles with 2nos. 40mm GI pipe bended sleeves 1.2m long and lighting arm bracket single (Drawing attached)</td>\n          <td class="c">Nos.</td>\n          <td class="r">87</td>\n          <td class="r">7,500.00</td>\n          <td class="r">6,52,500.00</td>\n        </tr><tr>\n          <td class="c">19.4</td>\n          <td>Junction box for lighting Wall/pole/Gate Light with Acc.</td>\n          <td class="c">Nos.</td>\n          <td class="r">113</td>\n          <td class="r">500.00</td>\n          <td class="r">56,500.00</td>\n        </tr><tr>\n          <td class="c">19.5</td>\n          <td>Street light 3m Long 65 mm dia. MS Pole</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">19.6</td>\n          <td>1.5 meter Long,  GI pipe  bracket with required acc. as per MR</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">19.7</td>\n          <td>0.9 meter Long,  MS angle bracket with required acc. as per MR</td>\n          <td class="c">Nos.</td>\n          <td class="r">24</td>\n          <td class="r">250.00</td>\n          <td class="r">6,000.00</td>\n        </tr><tr><td class="c">21</td><td class="heading">Electrical Safety Items</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">The scope transportation of material from store to site, fixing and installation as per the fire safety rules</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">21.1</td>\n          <td>Danger Board</td>\n          <td class="c">Nos.</td>\n          <td class="r">6</td>\n          <td class="r">100.00</td>\n          <td class="r">600.00</td>\n        </tr><tr>\n          <td class="c">21.2</td>\n          <td>Fire Buckets, 4 Nos., 13 Ltr. round bottom, filled with fine sand and fixed on floor mounted angle iron frame as per requirement of local authorities. Fire buckets shall be painted red from outside and white from inside with additional handle at the bottom.</td>\n          <td class="c">Set</td>\n          <td class="r">1</td>\n          <td class="r">400.00</td>\n          <td class="r">400.00</td>\n        </tr><tr>\n          <td class="c">21.3</td>\n          <td>Fixing with bracket/ supports etc wall/floor mounted fire extinguishers as per \ndetails below: Fixing ISI marked 10 kg capacity Dry Powder fire extinguisher with high pressure discharge hose, squeeze gripe nozzle 120 gms carbon dioxide cartridge, gun metal cap with initial charge of dry power. Both extinguisher and dry power to be ISI marked.</td>\n          <td class="c">Nos.</td>\n          <td class="r">24</td>\n          <td class="r">500.00</td>\n          <td class="r">12,000.00</td>\n        </tr><tr>\n          <td class="c">21.4</td>\n          <td>First Aid / Shock Treatment Chart, 700 x 500\n mm, rectangular shape, 80 GSM map litho paper, polyester film of 30 micron\n thick on both sides.</td>\n          <td class="c">Nos.</td>\n          <td class="r">6</td>\n          <td class="r">300.00</td>\n          <td class="r">1,800.00</td>\n        </tr><tr>\n          <td class="c">21.5</td>\n          <td>First Aid Box, Wall mounted type and marked with Red Cross against White painted box, as per ANSI/ISEA Z308.1-2014 standard. (Items as per attached specifications)</td>\n          <td class="c">Set</td>\n          <td class="r">2</td>\n          <td class="r">300.00</td>\n          <td class="r">600.00</td>\n        </tr><tr>\n          <td class="c">21.6</td>\n          <td>Fixing bilingual signboards and instruction tables of durable material, throughout the plant, for the purposes of operation, maintenance and security: Signboards and plates shall be appropriately sized in relation to the relevant item and its \nsurroundings. Details of the proposed inscription, size, material and colours shall be submitted to the Engineer in Charge for approval before any signboards or plates are manufactured. They shall be compatible with the instructions in the operation manual- Danger and caution signs (English and local language)</td>\n          <td class="c">Nos.</td>\n          <td class="r">4</td>\n          <td class="r">200.00</td>\n          <td class="r">800.00</td>\n        </tr><tr>\n          <td class="c">21.7</td>\n          <td>Installation of Electrical insulating rubber mats as per PWD specification for electrical Works, ISI marked confirming to IS: 15652 /2006 with one side anti-skid aberration marks and pasting the mat with synthetic rubber adhesive as required. All as per pre-approved by Engineer in charge For additional technical parameters of products/ work, refer   Annexure &quot;A&quot; attached with this BSR as per latest IS 1562 :2006., 33 KV, 3 mm thick with proof voltage 36 KV / 3 min. and Break Down Voltage 65 KV</td>\n          <td class="c">Sq.m</td>\n          <td class="r">50</td>\n          <td class="r">150.00</td>\n          <td class="r">7,500.00</td>\n        </tr><tr><td class="c">22</td><td class="heading">LPBS</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">22.1</td>\n          <td>Scope includes transportation of LPBS from store to site, fabrication of mounting stand/ work, erection, earthing, testing and commissioning  of LPBS. Any testing instruments/tools if required shall be in scope of sub-contractor.  Testing includes megger, any other test required at site shall be carried out by the sub-contractor. Scope also includes fabrication of structure steel  for mounting.</td>\n          <td class="c">Nos.</td>\n          <td class="r">10</td>\n          <td class="r">2,000.00</td>\n          <td class="r">20,000.00</td>\n        </tr><tr>\n          <td class="c">22.2</td>\n          <td>Scope includes transportation of LPBS cum power JB with PMU (PMU supply by JWIL Installation by Electrical sub contractor) , 6 nos. terminals suitable for 10 sq. mm cable from store to site, fabrication of mounting stand/ work, erection, earthing, testing and commissioning  of LPBS. Any testing instruments/tools if required shall be in scope of sub-contractor.  Testing includes megger, any other test required at site shall be carried out by the sub-contractor. Scope also includes fabrication of Structure steel  for mounting.</td>\n          <td class="c">No.</td>\n          <td class="r">6</td>\n          <td class="r">2,000.00</td>\n          <td class="r">12,000.00</td>\n        </tr><tr><td class="c">23</td><td class="heading">DG Set</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c"></td>\n          <td>Shifting from store to site, Installation testing and commissioning of diesel generation set of 62.5 KVA capacity including all associated accessories with AMF Panel</td>\n          <td class="c">Set</td>\n          <td class="r">2</td>\n          <td class="r">25,000.00</td>\n          <td class="r">50,000.00</td>\n        </tr><tr><td class="c">24</td><td class="heading">Battery Charger</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c"></td>\n          <td>Scope includes transportation of 110 VDC, 300 AH battery charger with VRLA/SMF battery bank and DC DB from store to site, fabrication work, erection, earthing, testing and commissioning. Testing &amp; instruments/tools if required shall be in scope of sub-contractor. Scope also includes fabrication of structure pedestals  for mounting shall also be fabricated by the sub-contractor.</td>\n          <td class="c">Set</td>\n          <td class="r">1</td>\n          <td class="r">1,200.00</td>\n          <td class="r">1,200.00</td>\n        </tr><tr>\n          <td class="c">26</td>\n          <td>Testing and relay setting of LT &amp; HT complete installation in presence of JWIL/client and required report preparation as per end client / CEIG guidelines.</td>\n          <td class="c">Lot</td>\n          <td class="r">1</td>\n          <td class="r">24,000.00</td>\n          <td class="r">24,000.00</td>\n        </tr><tr>\n          <td class="c">27</td>\n          <td>Liaisoning, getting Inspection &amp; safety clearance of LT &amp; HT complete electrical installation from electrical safety office (CEI). It will be the total responsibility of sub-contractor to obtain approval of entire electrical installation from electrical inspector. No extra expenses will be paid by us on this account.</td>\n          <td class="c">Lot</td>\n          <td class="r">1</td>\n          <td class="r">40,000.00</td>\n          <td class="r">40,000.00</td>\n        </tr><tr>\n          <td class="c">Note :</td>\n          <td>1) Refer Updated Technical Specification and Layout Drawings for intallation work details.</td>\n          <td class="c"></td>\n          <td class="r"></td>\n          <td class="r"></td>\n          <td class="r">52,75,305.00</td>\n        </tr><tr><td class="c"></td><td class="heading">2) Vendor to supply (Free of cost) complete consumables items for installation work.</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">3) After calibration of Instruments, Calibration certificates are required to be produced by agency.</td><td></td><td></td><td></td><td></td></tr>\n      <tr><td colspan="5" class="r b">Total Amount</td><td class="r b">1,05,50,610.00</td></tr>\n      <tr><td colspan="5" class="r b">CGST @ 9%</td><td class="r">9,49,554.90</td></tr>\n       <tr><td colspan="5" class="r b">SGST @ 9%</td><td class="r">9,49,554.90</td></tr>\n      <tr class="grand"><td colspan="5" class="r">Grand Total</td><td class="r">1,24,49,719.80</td></tr>\n    </tbody>\n  </table>\n  <div class="words"><span class="b">Amount in words:</span> Rupees One Crore Twenty Four Lakh Forty Nine Thousand Seven Hundred Nineteen and Eighty Paise Only</div>\n\n  <div class="footer">\n    <div class="sign">\n      <div class="b">For AMPERE ELECTRICALS</div>\n      <div class="space"></div>\n      <div>Authorised Signatory<br/>Berhampur, Ganjam, Odisha</div>\n    </div>\n  </div>\n</div></body></html>
11	2026-12-08 06:20:28.224774+00	admin@hrms.local	2026-12-08 06:20:28.224774+00	admin@hrms.local	12449719.80	10550610.00	Erection	4	M/S Megha Engineering &Infrastructures Ltd.	\N	1899109.80	2026-12-08	AE/MMEIL/26-27/5	UNPAID	\N	ra-2	test	<!DOCTYPE html>\n<html><head><meta charset="utf-8" />\n<title>Invoice AE/MMEIL/26-27/5</title>\n<style>\n  @page { size: A4; margin: 12mm; }\n  * { box-sizing: border-box; }\n  body { font-family: Arial, Helvetica, sans-serif; font-size: 11px; color: #000; margin: 0; padding: 12px; background: #fff; }\n  .sheet { max-width: 780px; margin: 0 auto; }\n  .letterhead { margin-bottom: 4px; }\n  .swoosh { display: block; width: 100%; height: 40px; }\n  .lh-main { display: flex; align-items: center; gap: 14px; padding: 4px 6px 8px; }\n  .lh-logo { width: 92px; height: auto; flex: none; }\n  .brand { font-size: 30px; font-weight: 800; letter-spacing: 0.5px; color: #0f3d9c; line-height: 1.1; }\n  .tagline { font-size: 10.5px; font-weight: 800; color: #0f3d9c; text-transform: uppercase; margin-top: 2px; }\n  .lh-address { font-size: 10px; margin-top: 6px; color: #0f3d9c; text-decoration: underline; }\n  .lh-bar { background: #0f3d9c; color: #fff; display: flex; justify-content: center; gap: 22px; padding: 6px 8px; font-size: 11px; }\n  .lh-bar span { display: inline-flex; align-items: center; gap: 6px; }\n  .lh-bar svg { width: 13px; height: 13px; }\n  .title { text-align: center; font-size: 16px; font-weight: 700; margin: 10px 0; text-decoration: underline; letter-spacing: 1px; }\n  table { width: 100%; border-collapse: collapse; }\n  .meta td { border: 1px solid #000; padding: 5px 6px; vertical-align: top; }\n  .items { margin-top: 10px; }\n  .items th, .items td { border: 1px solid #000; padding: 4px 6px; vertical-align: top; }\n  .items th { background: #e8eef9; font-weight: 700; text-align: center; }\n  .items tr { page-break-inside: avoid; }\n  .c { text-align: center; } .r { text-align: right; white-space: nowrap; } .b { font-weight: 700; }\n  .heading { font-weight: 700; text-decoration: underline; }\n  .grand td { font-weight: 700; background: #f3f3f3; }\n  .words { border: 1px solid #000; border-top: none; padding: 6px; }\n  .footer { display: flex; justify-content: flex-end; margin-top: 14px; gap: 16px; page-break-inside: avoid; }\n  .bank { line-height: 1.5; margin-top: 8px; padding-top: 6px; border-top: 1px solid #999; }\n  .sign { text-align: center; min-width: 220px; display: flex; flex-direction: column; justify-content: space-between; }\n  .sign .space { height: 60px; }\n  @media print {\n    body { padding: 0; -webkit-print-color-adjust: exact; print-color-adjust: exact; }\n    .items thead { display: table-header-group; }\n  }\n</style></head>\n<body><div class="sheet">\n  <div class="letterhead">\n    <svg class="swoosh" viewBox="0 0 800 56" preserveAspectRatio="none" aria-hidden="true">\n      <path d="M0 0 H800 V6 C610 46 260 56 0 42 Z" fill="#0f2f7f"/>\n      <path d="M0 0 H700 C570 24 260 34 0 24 Z" fill="#1f55d6"/>\n      <path d="M735 0 H800 V26 C780 12 760 5 735 0 Z" fill="#0f2f7f"/>\n    </svg>\n    <div class="lh-main">\n      <img class="lh-logo" src="http://localhost:5174/ampere-logo.png" alt="" />\n      <div>\n        <div class="brand">AMPERE ELECTRICALS</div>\n        <div class="tagline">In the business of electrical materials supply &amp; services</div>\n        <div class="lh-address">Regd. Office: Baidyanath Nagar, 1st Lane, Berhampur, Ganjam. Pin-760010</div>\n      </div>\n    </div>\n    <div class="lh-bar">\n      <span><svg viewBox="0 0 24 24" fill="#fff"><path d="M6.6 10.8c1.4 2.8 3.8 5.1 6.6 6.6l2.2-2.2c.3-.3.7-.4 1-.2 1.1.4 2.3.6 3.6.6.6 0 1 .4 1 1V20c0 .6-.4 1-1 1C10.6 21 3 13.4 3 4c0-.6.4-1 1-1h3.5c.6 0 1 .4 1 1 0 1.3.2 2.5.6 3.6.1.3 0 .7-.2 1l-2.3 2.2z"/></svg>+91 8688386229</span>\n      <span><svg viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2"><circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c3 3 3 15 0 18M12 3c-3 3-3 15 0 18"/></svg>ampereelectricals.in</span>\n      <span><svg viewBox="0 0 24 24"><rect x="2" y="5" width="20" height="14" rx="1.5" fill="#fff"/><path d="M2 7l10 7 10-7" stroke="#0f3d9c" fill="none" stroke-width="2"/></svg>info@ampereelectricals.in</span>\n    </div>\n  </div>\n\n  <div class="title">TAX INVOICE</div>\n\n  <table class="meta"><tr>\n    <td style="width:55%">\n      <div class="b">TO,</div>\n      <div class="b">M/S Megha Engineering &amp;Infrastructures Ltd.</div>\n      <div>M/S Megha Engineering &amp;Infrastructures Ltd.  Floor, Plot- 297, Nigam house oppsite to Madhuban kalyan mandap , saheed nagar , Bhubaneswar , odisha- 751002</div><div>Bhubaneswar, odisha</div><div>PIN - 585101</div>\n      \n      <div><span class="b">Vendor Code:</span> 28</div>\n      <div class="bank">\n        <div class="b">Bank Details</div>\n        <div>A/c Name: AMPERE ELECTRICALS</div>\n        <div>A/c No: 120014927572</div>\n        <div>Bank: Canara Bank, Berhampur Bijipur Branch</div>\n        <div>IFSC: CNRB0002839 &nbsp; MICR: 760015003</div>\n        <div>GSTIN: 21AOTPC9958A1ZW &nbsp; PAN: AOTPC9958A</div>\n      </div>\n    </td>\n    <td>\n      <div><span class="b">Invoice No:</span> AE/MMEIL/26-27/5</div>\n      <div><span class="b">Invoice Date:</span> 08.12.2026</div>\n      <div><span class="b">Bill Period:</span> ra-2</div>\n      <div><span class="b">Work Order No:</span> test</div>\n      <div><span class="b">Our GSTIN:</span> 21AOTPC9958A1ZW</div>\n    </td>\n  </tr>\n  \n  </table>\n\n  <table class="items">\n    <thead><tr>\n      <th style="width:7%">Sl.No</th>\n      <th>Description of Works/Services</th>\n      <th style="width:8%">Per</th>\n      <th style="width:9%">Qty</th>\n      <th style="width:13%">Unit Price</th>\n      <th style="width:15%">Total Amount</th>\n    </tr></thead>\n    <tbody>\n      <tr><td class="c">2</td><td class="heading">HT  Cable Laying &amp; Termination (From Client&#39;s 2Pole to WTP sub station 2 Pole Structure)</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes supply, transportation of cables from store to site, laying (as per approved drawing/doc), termination, testing &amp; commissioning etc. Testing  includes IR, Hi-pot and other test required for complete  the work shall be carried out by the sub-contractor.   All consumable, cable tags, ties, ferrules, route marker and insulation tape /testing instruments shall be in the scope of sub-contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">2.1</td>\n          <td>Laying of 33 KV(UE), 3Cx240 sqmm HT XLPE cables as per approved drawing</td>\n          <td class="c">M</td>\n          <td class="r">50</td>\n          <td class="r">200.00</td>\n          <td class="r">10,000.00</td>\n        </tr><tr>\n          <td class="c">2.2</td>\n          <td>Jointing /Termination of 33KV(UE), 3Cx240sqmm HT XLPE cable using outdoor terminatoin kit (For Client&#39;s 2Pole to WTP sub station 2 Pole Structure)</td>\n          <td class="c">Cable End</td>\n          <td class="r">2</td>\n          <td class="r">2,500.00</td>\n          <td class="r">5,000.00</td>\n        </tr><tr><td class="c">4</td><td class="heading">HT  Cable Laying &amp; Termination</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation of cables from store to site, laying (as per approved drawing/doc), termination, testing &amp; commissioning etc. Testing  includes IR, Hi-pot and other test required for complete  the work shall be carried out by the electrical contractor.   All consumable, cable tags, ties, ferrules, route marker and insulation tape /testing instruments shall be in the scope of electrical contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">4.1</td>\n          <td>Laying of 33 KV(UE), 3Cx240 sq.mm HT XLPE cables as per approved drawing</td>\n          <td class="c">M</td>\n          <td class="r">792</td>\n          <td class="r">160.00</td>\n          <td class="r">1,26,720.00</td>\n        </tr><tr>\n          <td class="c">4.2</td>\n          <td>Termination of 33KV(UE), 3Cx240 sq.mm HT XLPE cable using indoor and outdoor terminatoin kit</td>\n          <td class="c">Cable End</td>\n          <td class="r">12</td>\n          <td class="r">2,500.00</td>\n          <td class="r">30,000.00</td>\n        </tr><tr>\n          <td class="c">4.3</td>\n          <td>Laying of 3.3 KV(UE), 3Cx240 sq.mm HT XLPE cables as per approved drawing</td>\n          <td class="c">M</td>\n          <td class="r">3,050</td>\n          <td class="r">160.00</td>\n          <td class="r">4,88,000.00</td>\n        </tr><tr>\n          <td class="c">4.4</td>\n          <td>Termination of 3.3KV(UE), 3Cx240 sq.mm HT XLPE cable using indoor and outdoor terminatoin kit</td>\n          <td class="c">Cable End</td>\n          <td class="r">82</td>\n          <td class="r">2,500.00</td>\n          <td class="r">2,05,000.00</td>\n        </tr><tr><td class="c">5</td><td class="heading">33 KV, 630 Amps Indoor VCB Panel</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation of VCB panel  from store to site, fabrication of steel structure, erection, earthing, IR/HV testing, and commissioning of VCB panel. All testing with equipments shall be in scope of El. contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">5.1</td>\n          <td>33 KV,630 Amps, VCB panel (2I/C+1B/C+4O/G) 630A  indoor type with Al busbar as per approved SLD.</td>\n          <td class="c">Set</td>\n          <td class="r">1</td>\n          <td class="r">20,000.00</td>\n          <td class="r">20,000.00</td>\n        </tr><tr><td class="c">6</td><td class="heading">3.3 KV, 1600 Amps Indoor VCB Panel</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation of VCB panel  from store to site, fabrication of steel structure, erection, earthing, IR/HV testing, and commissioning of VCB panel. All testing with equipments shall be in scope of El. contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">6.1</td>\n          <td>3.3 KV,1600 Amps, VCB panel (2I/C+1B/C) and 630A, 6O/G  indoor type with Al busbar as per approved SLD.</td>\n          <td class="c">Set</td>\n          <td class="r">1</td>\n          <td class="r">20,000.00</td>\n          <td class="r">20,000.00</td>\n        </tr><tr><td class="c">7</td><td class="heading">Power Transformer</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation of transformer with accessories   from store to transformer yard, erection, earthing, testing and commissioning complete. All testing equipments  required shall be in scope of sub-contractor for completion of site.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">7.1</td>\n          <td>33/0.433KV, 400KVA, ONAN, Vector group: Dyn11 outdoor transformer with all required accessories.</td>\n          <td class="c">Nos.</td>\n          <td class="r">2</td>\n          <td class="r">30,000.00</td>\n          <td class="r">60,000.00</td>\n        </tr><tr>\n          <td class="c">7.1</td>\n          <td>33/3.3KV, 8000KVA, ONAN, Vector group: Dyn11 outdoor transformer with OLTC &amp; RTCC Panel and 1000A NGR panel</td>\n          <td class="c">Sets</td>\n          <td class="r">2</td>\n          <td class="r">1,00,000.00</td>\n          <td class="r">2,00,000.00</td>\n        </tr><tr><td class="c">9</td><td class="heading">MV/ LT Panels</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope Includes transportation of 3300/415V AC, 3P, 4W, 50 Hz LT panels from store to site, fabrication of steel structure, installation, earthing, testing and commissioning. Consumable materials such as insulation tape, cable ties, clamps etc. and testing equipments for commissioning of MV/LT panels shall be in the scope of electrical contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">9.1</td>\n          <td>HT Capacitor Bank Panel (460KVAR,3.3KV) (As per approved Drawing)</td>\n          <td class="c">Nos.</td>\n          <td class="r">6</td>\n          <td class="r">15,000.00</td>\n          <td class="r">90,000.00</td>\n        </tr><tr>\n          <td class="c">9.2</td>\n          <td>FCMA Starter Panel(1100KW,3.3KV) (As per approved Drawing)</td>\n          <td class="c">Nos.</td>\n          <td class="r">6</td>\n          <td class="r">15,000.00</td>\n          <td class="r">90,000.00</td>\n        </tr><tr>\n          <td class="c">9.3</td>\n          <td>Main LT Panel (As per approved Drawing)</td>\n          <td class="c">No.</td>\n          <td class="r">1</td>\n          <td class="r">28,000.00</td>\n          <td class="r">28,000.00</td>\n        </tr><tr>\n          <td class="c">9.4</td>\n          <td>APFC Panel 120KVAR (As per approved Drawing)</td>\n          <td class="c">No.</td>\n          <td class="r">1</td>\n          <td class="r">12,000.00</td>\n          <td class="r">12,000.00</td>\n        </tr><tr>\n          <td class="c">9.5</td>\n          <td>PDB Panel (As per approved Drawing)</td>\n          <td class="c">No.</td>\n          <td class="r">1</td>\n          <td class="r">12,000.00</td>\n          <td class="r">12,000.00</td>\n        </tr><tr><td class="c">10</td><td class="heading">LT Cables (1.1KV Grade)</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation from store to site, length measurement, laying on cable tray/ in soil (buried) trench with excavation and backfilling(with materials), testing &amp; commissioning  complete. All consumables, cable tags, ties, ferrules and insulation tape etc. shall be in the scope of sub-contractor (free of cost).</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">10.1</td>\n          <td>3.5C x 150 sqmm,stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">m</td>\n          <td class="r">2,233</td>\n          <td class="r">100.00</td>\n          <td class="r">2,23,300.00</td>\n        </tr><tr>\n          <td class="c">10.2</td>\n          <td>3.5C x 25 sqmm, stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">m</td>\n          <td class="r">2,107</td>\n          <td class="r">50.00</td>\n          <td class="r">1,05,350.00</td>\n        </tr><tr>\n          <td class="c">10.3</td>\n          <td>3C x 4 sqmm, stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">m</td>\n          <td class="r">9,661</td>\n          <td class="r">30.00</td>\n          <td class="r">2,89,830.00</td>\n        </tr><tr>\n          <td class="c">10.4</td>\n          <td>4C x 10 sqmm, stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">m</td>\n          <td class="r">5,130</td>\n          <td class="r">60.00</td>\n          <td class="r">3,07,800.00</td>\n        </tr><tr>\n          <td class="c">10.5</td>\n          <td>4C X 2.5 sqmm ,Cu stranded Conductor, XLPE/PVC Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">m</td>\n          <td class="r">6,254</td>\n          <td class="r">30.00</td>\n          <td class="r">1,87,620.00</td>\n        </tr><tr><td class="c">11</td><td class="heading">Glanding &amp; termination of above cable ends using double compression Ni plated  brass cable glands &amp; AL/Copper lugs of 1.1 KV grade of LT Cables</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">11.1</td>\n          <td>3.5C x 150 sqmm,stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">No. of end</td>\n          <td class="r">42</td>\n          <td class="r">300.00</td>\n          <td class="r">12,600.00</td>\n        </tr><tr>\n          <td class="c">11.2</td>\n          <td>3.5C x 25 sqmm, stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">No. of end</td>\n          <td class="r">44</td>\n          <td class="r">150.00</td>\n          <td class="r">6,600.00</td>\n        </tr><tr>\n          <td class="c">11.3</td>\n          <td>3C x 4 sqmm, stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">No. of end</td>\n          <td class="r">364</td>\n          <td class="r">50.00</td>\n          <td class="r">18,200.00</td>\n        </tr><tr>\n          <td class="c">11.4</td>\n          <td>4C x 10 sqmm, stranded AL Conductor, XLPE Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">No. of end</td>\n          <td class="r">188</td>\n          <td class="r">70.00</td>\n          <td class="r">13,160.00</td>\n        </tr><tr>\n          <td class="c">11.5</td>\n          <td>4C X 2.5 sqmm ,Cu stranded Conductor, XLPE/PVC Insulated, Armoured Cable, 1.1kV Grade.</td>\n          <td class="c">No. of end</td>\n          <td class="r">140</td>\n          <td class="r">30.00</td>\n          <td class="r">4,200.00</td>\n        </tr><tr><td class="c">12</td><td class="heading">Cable Trays</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes GI cable Trays shifting from store to site and erection work. Consumables, i.e. welding rods, zinc primer, paint  and tools as required shall be in the scope of sub-contractor. Scope also includes fabrication of supporting structural &amp; insert plates required for erection of different type cable trays. After welding, joint shall be treated with 2 layers of primer &amp; 1 layer of paint.  Any other related work required for completion shall be carried out by the sub-contractor(Electrical).</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">12.1</td>\n          <td>600(W) x 62.5(H) GI Ladder type, 2mm thick</td>\n          <td class="c">m</td>\n          <td class="r">350</td>\n          <td class="r">200.00</td>\n          <td class="r">70,000.00</td>\n        </tr><tr>\n          <td class="c">12.2</td>\n          <td>450(W) x 62.5(H) GI Perforated type, 2mm thick</td>\n          <td class="c">m</td>\n          <td class="r">75</td>\n          <td class="r">180.00</td>\n          <td class="r">13,500.00</td>\n        </tr><tr>\n          <td class="c">12.3</td>\n          <td>450(W) x 62.5(H) GI Ladder type, 2mm thick</td>\n          <td class="c">m</td>\n          <td class="r">200</td>\n          <td class="r">180.00</td>\n          <td class="r">36,000.00</td>\n        </tr><tr>\n          <td class="c">12.4</td>\n          <td>300(W) x 62.5(H) GI Perforated type, 2mm thick</td>\n          <td class="c">m</td>\n          <td class="r">450</td>\n          <td class="r">170.00</td>\n          <td class="r">76,500.00</td>\n        </tr><tr>\n          <td class="c">12.5</td>\n          <td>150(W) x 50(H) GI Perforated type, 1.6mm thick</td>\n          <td class="c">m</td>\n          <td class="r">150</td>\n          <td class="r">155.00</td>\n          <td class="r">23,250.00</td>\n        </tr><tr>\n          <td class="c">12.6</td>\n          <td>100(W) x 50(H) GI Perforated type, 1.6mm thick</td>\n          <td class="c">m</td>\n          <td class="r">300</td>\n          <td class="r">130.00</td>\n          <td class="r">39,000.00</td>\n        </tr><tr>\n          <td class="c">12.7</td>\n          <td>100(W) x 50(H) GI Perforated type, 1.6mm thick (For RTU)</td>\n          <td class="c">m</td>\n          <td class="r">700</td>\n          <td class="r">130.00</td>\n          <td class="r">91,000.00</td>\n        </tr><tr>\n          <td class="c">12.8</td>\n          <td>Coupler Plate 3mm Thick. with GI nut bolt and double washer for above cable trays (Part of above cable trays)</td>\n          <td class="c">Lot</td>\n          <td class="r">1</td>\n          <td class="r">2,400.00</td>\n          <td class="r">2,400.00</td>\n        </tr><tr><td class="c"></td><td class="heading">Strucural Materials - Angles, channels etc as per approved drawing</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">12.9</td>\n          <td>ISMC 100(L)X50(W)X5(TH)mm</td>\n          <td class="c">m</td>\n          <td class="r">200</td>\n          <td class="r">70.00</td>\n          <td class="r">14,000.00</td>\n        </tr><tr>\n          <td class="c">12.1</td>\n          <td>ISMC 75x40x5 mm</td>\n          <td class="c">m</td>\n          <td class="r">100</td>\n          <td class="r">50.00</td>\n          <td class="r">5,000.00</td>\n        </tr><tr>\n          <td class="c">12.11</td>\n          <td>ISA 50x50x6 mm</td>\n          <td class="c">m</td>\n          <td class="r">550</td>\n          <td class="r">40.00</td>\n          <td class="r">22,000.00</td>\n        </tr><tr><td class="c">13</td><td class="heading">Chequered Plate</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">13.1</td>\n          <td>Shifting and fixing of chequered plate 6 mm thick. conforming to IS:3502 (2009) and IS:2062 grade on cable trench as per approved drawing</td>\n          <td class="c">Sq m</td>\n          <td class="r">100</td>\n          <td class="r">40.00</td>\n          <td class="r">4,000.00</td>\n        </tr><tr><td class="c">14</td><td class="heading">PVC / Hume Pipes</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation of pipes from store to site, fixing, excavation &amp; backfilling with required accessories to complete the work  as per approved drawing / Documents.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">14.1</td>\n          <td>150 Φ PVC Pipe, PN10 rating</td>\n          <td class="c">m</td>\n          <td class="r">80</td>\n          <td class="r">50.00</td>\n          <td class="r">4,000.00</td>\n        </tr><tr>\n          <td class="c">14.2</td>\n          <td>100Φ PVC Pipe, PN 10 rating</td>\n          <td class="c">m</td>\n          <td class="r">20</td>\n          <td class="r">30.00</td>\n          <td class="r">600.00</td>\n        </tr><tr>\n          <td class="c">14.3</td>\n          <td>300Φ NP2 Class RCC Pipe with Spigot &amp; Socketing</td>\n          <td class="c">m</td>\n          <td class="r">35</td>\n          <td class="r">90.00</td>\n          <td class="r">3,150.00</td>\n        </tr><tr>\n          <td class="c">14.4</td>\n          <td>125 dia, Class B GI Pipe</td>\n          <td class="c">m</td>\n          <td class="r">10</td>\n          <td class="r">40.00</td>\n          <td class="r">400.00</td>\n        </tr><tr>\n          <td class="c">14.5</td>\n          <td>Insert Plate fixing with Anchor Bolt 10mm, 75mm long, Bolt type</td>\n          <td class="c">Lot</td>\n          <td class="r">1</td>\n          <td class="r">4,000.00</td>\n          <td class="r">4,000.00</td>\n        </tr><tr><td class="c">15</td><td class="heading">EARTHING SYSTEM</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">The Scope includes transportation of  Earthing material &amp; Accessories, excavation &amp; construction of earth pits and brick/RCC walled earthing chamber as per drawing,  erection (Excavation &amp; Backfilling 600mm below ground), testing as per IS:3043 and commissioning. Consumables such as welding rods, zinc primer &amp; paint as required shall be in scope of sub-contractor (Electrical).  After welding, joint shall be treated with 2 layers of primer &amp; 1 layer of epoxy paint. Testing of earthing system shall be carried out by the sub-contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">15.1</td>\n          <td>GI Plate (600x600x6)mm Earthing Pit with 7mt. 50x6 GI strip, 3mt.,40mm GI Pipe, Earthing Chamber &amp; CI Cover (300x300)mm fixing complete in all respects (As per approved earthing Layout drawing)</td>\n          <td class="c">Set</td>\n          <td class="r">26</td>\n          <td class="r">4,500.00</td>\n          <td class="r">1,17,000.00</td>\n        </tr><tr>\n          <td class="c">15.2</td>\n          <td>Laying of Earthing strip GI 50x6 mm</td>\n          <td class="c">m</td>\n          <td class="r">873</td>\n          <td class="r">40.00</td>\n          <td class="r">34,920.00</td>\n        </tr><tr>\n          <td class="c">15.3</td>\n          <td>Laying of Earthing strip GI 32x6 mm</td>\n          <td class="c">m</td>\n          <td class="r">200</td>\n          <td class="r">30.00</td>\n          <td class="r">6,000.00</td>\n        </tr><tr>\n          <td class="c">15.4</td>\n          <td>Laying of Earthing strip GI 25x3 mm</td>\n          <td class="c">m</td>\n          <td class="r">2,400</td>\n          <td class="r">25.00</td>\n          <td class="r">60,000.00</td>\n        </tr><tr>\n          <td class="c">15.5</td>\n          <td>Laying of 8 SWG GI Wire</td>\n          <td class="c">m</td>\n          <td class="r">500</td>\n          <td class="r">15.00</td>\n          <td class="r">7,500.00</td>\n        </tr><tr><td class="c"></td><td class="heading">LIGHTNING PROTECTION SYSTEM</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">15.6</td>\n          <td>GI Plate (600x600x6)mm Earthing Pit with 7mt. 50x6 GI strip, 3.5mt.,40mm GI Pipe, Earthing Chamber &amp; CI Cover (300x300)mm fixing complete in all respects (As per approved earthing Layout drawing)(LIGHTNING PROTECTION SYSTEM)</td>\n          <td class="c">Set</td>\n          <td class="r">12</td>\n          <td class="r">4,500.00</td>\n          <td class="r">54,000.00</td>\n        </tr><tr>\n          <td class="c">15.7</td>\n          <td>Laying of Earthing strip GI 50x6 mm</td>\n          <td class="c">m</td>\n          <td class="r">36</td>\n          <td class="r">40.00</td>\n          <td class="r">1,440.00</td>\n        </tr><tr>\n          <td class="c">15.8</td>\n          <td>Laying of Earthing strip GI 25x5 mm</td>\n          <td class="c">m</td>\n          <td class="r">375</td>\n          <td class="r">25.00</td>\n          <td class="r">9,375.00</td>\n        </tr><tr>\n          <td class="c">15.9</td>\n          <td>Laying of 8 SWG GI Wire</td>\n          <td class="c">m</td>\n          <td class="r">200</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">15.9</td>\n          <td>Installetion of Air Terminals - Solid hot dip galvanised 25 mm dia., 2000 mm height rod with spikes / finials at top as per approved drawing, base plate with 4 nos.,10 mm dia. Holes and 2 no. terminals for bolting down earthing strip/conductor as per attached drawing.</td>\n          <td class="c">Nos.</td>\n          <td class="r">12</td>\n          <td class="r">1,000.00</td>\n          <td class="r">12,000.00</td>\n        </tr><tr>\n          <td class="c">15.1</td>\n          <td>Installation of Test link between down conductor &amp; earth pit-Test Link with 16 SWG GS enclosure as per attached drawing and as per IEC 62561-1.</td>\n          <td class="c">Nos.</td>\n          <td class="r">12</td>\n          <td class="r">500.00</td>\n          <td class="r">6,000.00</td>\n        </tr><tr>\n          <td class="c">15.11</td>\n          <td>1CX70 sqmm AL Cable Laying and termination</td>\n          <td class="c">m</td>\n          <td class="r">100</td>\n          <td class="r">200.00</td>\n          <td class="r">20,000.00</td>\n        </tr><tr><td class="c"></td><td class="heading">G.I. EARTHING SYSTEM (FOR 34 NOS. RTU SYSTEM)</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">15.12</td>\n          <td>GI Plate (600x600x6)mm Earthing Pit with 7mt. 50x6 GI strip, 3mt.,20mm GI Pipe, Earthing Chamber &amp; CI Cover (300x300)mm fixing complete in all respects (As per approved earthing Layout drawing)</td>\n          <td class="c">Set</td>\n          <td class="r">34</td>\n          <td class="r">4,500.00</td>\n          <td class="r">1,53,000.00</td>\n        </tr><tr>\n          <td class="c">15.13</td>\n          <td>Laying of Earthing strip GI 25x3 mm</td>\n          <td class="c">m</td>\n          <td class="r">680</td>\n          <td class="r">25.00</td>\n          <td class="r">17,000.00</td>\n        </tr><tr>\n          <td class="c">15.14</td>\n          <td>Laying of 8 SWG GI Wire</td>\n          <td class="c">m</td>\n          <td class="r">340</td>\n          <td class="r">15.00</td>\n          <td class="r">5,100.00</td>\n        </tr><tr><td class="c">16</td><td class="heading">Scope includes earthing material shifting from store to site, installation of earth pits, earthing strip/cable laying, termination, earth resistance testing and commissioning of CU earthing system as per approved earthing layout &amp; MR.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">16.1</td>\n          <td>600 x 600 x 3mm Thick Cu. Plate Earthing complet with eahing chamber(As per approved earthing layout drawing)</td>\n          <td class="c">Set</td>\n          <td class="r">28</td>\n          <td class="r">4,500.00</td>\n          <td class="r">1,26,000.00</td>\n        </tr><tr>\n          <td class="c">16.2</td>\n          <td>Laying of Cu. 32x6 Electrolytic grade strip</td>\n          <td class="c">M</td>\n          <td class="r">466</td>\n          <td class="r">30.00</td>\n          <td class="r">13,980.00</td>\n        </tr><tr>\n          <td class="c">16.3</td>\n          <td>Laying of Cu. 50x6 Electrolytic grade strip</td>\n          <td class="c">M</td>\n          <td class="r">350</td>\n          <td class="r">40.00</td>\n          <td class="r">14,000.00</td>\n        </tr><tr>\n          <td class="c">16.4</td>\n          <td>25 Sq.mm, Single core, PVC insulated Cu. Flexible earthing cable. (Green Colour)</td>\n          <td class="c">M</td>\n          <td class="r">30</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">16.5</td>\n          <td>Laying of 25 Sq.mm, Single core, PVC insulated Cu. Flexible earthing cable. (Green Colour)</td>\n          <td class="c">M</td>\n          <td class="r">90</td>\n          <td class="r">60.00</td>\n          <td class="r">5,400.00</td>\n        </tr><tr>\n          <td class="c">16.6</td>\n          <td>Laying of 2.5 Sq.mm, Single core, PVC insulated Cu. Flexible earthing cable. (Green Colour)</td>\n          <td class="c">M</td>\n          <td class="r">90</td>\n          <td class="r">30.00</td>\n          <td class="r">2,700.00</td>\n        </tr><tr><td class="c">17</td><td class="heading">Indoor &amp; Outdoor Lighting system</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation of luminaires from store to site, installation on wall /  hanging by conduit as required, wiring, testing and commissioning as per approved lighting layout. Supply of conduit for hanging fixtures &amp; its accessories if required shall be in the scope of sub-contractor. Testing instruments/tools, insulation tape  etc. as required shall be in the scope of sub-contractor.  Any other test such as lux level measurement required for completion of lighting system shall be carried out by the sub-contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">17.1</td>\n          <td>40W LED light fitting ; Cat. Ref. Bajaj F190538 BCLAB SP 44L LED CW PC SD or Eq.</td>\n          <td class="c">Nos.</td>\n          <td class="r">83</td>\n          <td class="r">300.00</td>\n          <td class="r">24,900.00</td>\n        </tr><tr>\n          <td class="c">17.2</td>\n          <td>80W LED mediumbay light fitting;  Cat. Ref. Bajaj H220607 Optibay 80W WH NB PC SD or Eq..</td>\n          <td class="c">Nos.</td>\n          <td class="r">42</td>\n          <td class="r">350.00</td>\n          <td class="r">14,700.00</td>\n        </tr><tr>\n          <td class="c">17.3</td>\n          <td>HPSV tubular lamp normal output  (1X400Watt) or Eq. LED Fitting (Fitting for 0.9M Bracket)</td>\n          <td class="c">Nos.</td>\n          <td class="r">24</td>\n          <td class="r">500.00</td>\n          <td class="r">12,000.00</td>\n        </tr><tr>\n          <td class="c">17.4</td>\n          <td>1 X 250 Watt or Eq. LED Fitting.(Fitting for 25M High Mast)</td>\n          <td class="c">Nos.</td>\n          <td class="r">48</td>\n          <td class="r">800.00</td>\n          <td class="r">38,400.00</td>\n        </tr><tr>\n          <td class="c">17.5</td>\n          <td>LED street light fixture 60 Watt.(Fitting for swaged tubular pole)</td>\n          <td class="c">Nos.</td>\n          <td class="r">87</td>\n          <td class="r">600.00</td>\n          <td class="r">52,200.00</td>\n        </tr><tr>\n          <td class="c">17.6</td>\n          <td>LED street light fixture 80-90 watt (Fitting For Octagonal pole )</td>\n          <td class="c">Nos.</td>\n          <td class="r">50</td>\n          <td class="r">800.00</td>\n          <td class="r">40,000.00</td>\n        </tr><tr>\n          <td class="c">17.6</td>\n          <td>1x18W (CFL), Gate light fixture suitable for out door installation with lamp, Cat Ref. CFPT18 or equiv. LED fitting</td>\n          <td class="c">Nos.</td>\n          <td class="r">4</td>\n          <td class="r">600.00</td>\n          <td class="r">2,400.00</td>\n        </tr><tr>\n          <td class="c">17.7</td>\n          <td>Portable 11W Emergency Light with in-built battery of 3 hrs. back-up</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">17.8</td>\n          <td>Warning light with lamp RED colour,  Cat Ref. BG AV 302 LED or Equiv.</td>\n          <td class="c">Nos.</td>\n          <td class="r">4</td>\n          <td class="r">250.00</td>\n          <td class="r">1,000.00</td>\n        </tr><tr>\n          <td class="c">11.8</td>\n          <td>1 x 250W HPSV, Street light fixture with lamp (Suitable for outdoor installation on pole) (CAT.BGEST 250 SV WN PDC IP66 WOB or Equiv. LED fitting)</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">11.9</td>\n          <td>1 x 70W HPSV, Street light fixture with lamp :  (Suitable for outdoor installation on pole) CAT.BGEST 70 SV FG SHN IP66 WOB OR EQUIV LED fitting)</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">11.1</td>\n          <td>11W Bulkhead (Suitable for out door installation)</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr><td class="c">18</td><td class="heading">Installation testing and commissioning of following electrical equipments</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes transportation  from store to site, installation  as required, wiring, testing and commissioning as per approved layout. Any accessories if required shall be in the scope of sub-contractor. Testing instruments/tools, insulation tape  etc. as per requirement shall be in the scope of sub-contractor.</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">18.1</td>\n          <td>Exhaust fan,225 mm sweep with louvers</td>\n          <td class="c">Nos.</td>\n          <td class="r">2</td>\n          <td class="r">800.00</td>\n          <td class="r">1,600.00</td>\n        </tr><tr>\n          <td class="c">18.2</td>\n          <td>Exhaust fan,450 mm sweep with louvers</td>\n          <td class="c">Nos.</td>\n          <td class="r">18</td>\n          <td class="r">800.00</td>\n          <td class="r">14,400.00</td>\n        </tr><tr>\n          <td class="c">18.3</td>\n          <td>Ceiling fan, 1200 mm sweep</td>\n          <td class="c">Nos.</td>\n          <td class="r">5</td>\n          <td class="r">400.00</td>\n          <td class="r">2,000.00</td>\n        </tr><tr>\n          <td class="c">18.4</td>\n          <td>Wall mounting  Fan, 400 mm Sweep, 240VAC</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">18.5</td>\n          <td>63A, 415 V, 3 phase, 4 pin, metal Clad-Plug &amp; Sockets with MCB and earthing contact, Welding receptacle wall/column mounted type as per MR</td>\n          <td class="c">No.</td>\n          <td class="r">1</td>\n          <td class="r">960.00</td>\n          <td class="r">960.00</td>\n        </tr><tr>\n          <td class="c">18.6</td>\n          <td>2 Ton Air Conditioner with required tubing and fittings as per MR</td>\n          <td class="c">No.</td>\n          <td class="r">2</td>\n          <td class="r">2,000.00</td>\n          <td class="r">4,000.00</td>\n        </tr><tr>\n          <td class="c">18.7</td>\n          <td>Industrial metal Clad 32A Plug &amp; Socket with 20A MCB for AC as per MR</td>\n          <td class="c">No.</td>\n          <td class="r">2</td>\n          <td class="r">250.00</td>\n          <td class="r">500.00</td>\n        </tr><tr>\n          <td class="c">18.8</td>\n          <td>Door Bell</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r">100.00</td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">18.9</td>\n          <td>4 Way TPN DB double door with ELCB &amp; MCBs as per MR</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r">500.00</td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">18.1</td>\n          <td>6 Way TPN DB double door with ELCB &amp; MCBs as per MR</td>\n          <td class="c">Nos.</td>\n          <td class="r">2</td>\n          <td class="r">500.00</td>\n          <td class="r">1,000.00</td>\n        </tr><tr>\n          <td class="c">18.11</td>\n          <td>8 Way TPN DB double door with RCCB &amp; mCBs</td>\n          <td class="c">No.</td>\n          <td class="r">0</td>\n          <td class="r">500.00</td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">18.12</td>\n          <td>8 Way TPN DB double door with ELCB &amp; MCBs as per MR</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r">500.00</td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">18.13</td>\n          <td>Modular type switch board with switch and socket etc. (as per approved lighting layout drawing and MR)</td>\n          <td class="c">Nos.</td>\n          <td class="r">13</td>\n          <td class="r">250.00</td>\n          <td class="r">3,250.00</td>\n        </tr><tr>\n          <td class="c">18.14</td>\n          <td>Modular type switch board with 5/15A switch.and socket as per MR</td>\n          <td class="c">Nos.</td>\n          <td class="r">6</td>\n          <td class="r">250.00</td>\n          <td class="r">1,500.00</td>\n        </tr><tr><td class="c">19</td><td class="heading">LIGHTING POLE</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">Scope includes shifting from store to site, installation, testing,  excavation, concreting &amp; backfilling and commissioning (as per approved layout).  All consumable supply such as clamps nut bolts etc. shall be included in the scope of sub-contractor i.e. all civil work with materials (As per approved drawing)</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">19.1</td>\n          <td>High mast lighting  system  (as  per  CP3-TRT/1996  of  ILE,  UK) consisting  of  totally  hot  dip  galvanised  by  single dipped method high mast, lantern carriage suitable for up to 12 nos  luminaries,  mast  head  assembly,  two  nos  aviation obstruction neon lights, double drum type self sustaining winch,  integral  power  tool(  winch  motor  with  control circuit) hot dipped galvanised heavy duty pipe lightening finial,  suitable  ropes  and  CC  foundation    of  M-15  grade complete as required. The mast is constructed from mild steel  plates  (as  per  BS-EN  10025)  cut  and  folded  to form a polygonal section, telescopic jointed and welding as per BS 5135. The complete work shall be supervised and  certified  by  the  manufacturers  for  satisfactory supply,  erection,  testing  and commissioning  of  high mast.  with  all  accessories,  which  also  includs  internal electrical  cable  and  panel  with  foundation. 25 Mtr Hm (in 2 section)</td>\n          <td class="c">Nos.</td>\n          <td class="r">4</td>\n          <td class="r">40,000.00</td>\n          <td class="r">1,60,000.00</td>\n        </tr><tr>\n          <td class="c">19.2</td>\n          <td>Octagonal  pole  with inbuilt JB (10A-8 terminals+6A-MCB+N/L)of  following length  and dimension  as per table-3 with  base  plate  on the  cement  concrete  foundation with  the  help  of  anchor  bolts  of  grade  6.8  (IS 1367  P  III  ).  The  pole  shall  be  made  of  S-355JO  grade steel  sheet  ,  folded  lengthwise  to obtained  Octagonal shape,  having  single  longitudinal  seam  weld  and  hot dipped  galvanised  internally  &amp;  externally  in  accordance with  IS  2629.  The  pole  shall have  a  weatherproof  flush door  and  locking  arrangements.  The  complete  work shall  be  supervised  and  certified  by  the  manufacturers for  satisfactory  supply of 8 meter height + Fixing  of  hot  dipped  galvanised Overhang (60 X 3.25 mm) with cap (250 x 137.9 x 4.05 mm) over the poles                (Single arm overhang )</td>\n          <td class="c">Nos.</td>\n          <td class="r">50</td>\n          <td class="r">7,500.00</td>\n          <td class="r">3,75,000.00</td>\n        </tr><tr>\n          <td class="c">19.3</td>\n          <td>7.5 Meter long, steel tubular poles with 2nos. 40mm GI pipe bended sleeves 1.2m long and lighting arm bracket single (Drawing attached)</td>\n          <td class="c">Nos.</td>\n          <td class="r">87</td>\n          <td class="r">7,500.00</td>\n          <td class="r">6,52,500.00</td>\n        </tr><tr>\n          <td class="c">19.4</td>\n          <td>Junction box for lighting Wall/pole/Gate Light with Acc.</td>\n          <td class="c">Nos.</td>\n          <td class="r">113</td>\n          <td class="r">500.00</td>\n          <td class="r">56,500.00</td>\n        </tr><tr>\n          <td class="c">19.5</td>\n          <td>Street light 3m Long 65 mm dia. MS Pole</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">19.6</td>\n          <td>1.5 meter Long,  GI pipe  bracket with required acc. as per MR</td>\n          <td class="c">Nos.</td>\n          <td class="r">0</td>\n          <td class="r"></td>\n          <td class="r">0.00</td>\n        </tr><tr>\n          <td class="c">19.7</td>\n          <td>0.9 meter Long,  MS angle bracket with required acc. as per MR</td>\n          <td class="c">Nos.</td>\n          <td class="r">24</td>\n          <td class="r">250.00</td>\n          <td class="r">6,000.00</td>\n        </tr><tr><td class="c">21</td><td class="heading">Electrical Safety Items</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">The scope transportation of material from store to site, fixing and installation as per the fire safety rules</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">21.1</td>\n          <td>Danger Board</td>\n          <td class="c">Nos.</td>\n          <td class="r">6</td>\n          <td class="r">100.00</td>\n          <td class="r">600.00</td>\n        </tr><tr>\n          <td class="c">21.2</td>\n          <td>Fire Buckets, 4 Nos., 13 Ltr. round bottom, filled with fine sand and fixed on floor mounted angle iron frame as per requirement of local authorities. Fire buckets shall be painted red from outside and white from inside with additional handle at the bottom.</td>\n          <td class="c">Set</td>\n          <td class="r">1</td>\n          <td class="r">400.00</td>\n          <td class="r">400.00</td>\n        </tr><tr>\n          <td class="c">21.3</td>\n          <td>Fixing with bracket/ supports etc wall/floor mounted fire extinguishers as per \ndetails below: Fixing ISI marked 10 kg capacity Dry Powder fire extinguisher with high pressure discharge hose, squeeze gripe nozzle 120 gms carbon dioxide cartridge, gun metal cap with initial charge of dry power. Both extinguisher and dry power to be ISI marked.</td>\n          <td class="c">Nos.</td>\n          <td class="r">24</td>\n          <td class="r">500.00</td>\n          <td class="r">12,000.00</td>\n        </tr><tr>\n          <td class="c">21.4</td>\n          <td>First Aid / Shock Treatment Chart, 700 x 500\n mm, rectangular shape, 80 GSM map litho paper, polyester film of 30 micron\n thick on both sides.</td>\n          <td class="c">Nos.</td>\n          <td class="r">6</td>\n          <td class="r">300.00</td>\n          <td class="r">1,800.00</td>\n        </tr><tr>\n          <td class="c">21.5</td>\n          <td>First Aid Box, Wall mounted type and marked with Red Cross against White painted box, as per ANSI/ISEA Z308.1-2014 standard. (Items as per attached specifications)</td>\n          <td class="c">Set</td>\n          <td class="r">2</td>\n          <td class="r">300.00</td>\n          <td class="r">600.00</td>\n        </tr><tr>\n          <td class="c">21.6</td>\n          <td>Fixing bilingual signboards and instruction tables of durable material, throughout the plant, for the purposes of operation, maintenance and security: Signboards and plates shall be appropriately sized in relation to the relevant item and its \nsurroundings. Details of the proposed inscription, size, material and colours shall be submitted to the Engineer in Charge for approval before any signboards or plates are manufactured. They shall be compatible with the instructions in the operation manual- Danger and caution signs (English and local language)</td>\n          <td class="c">Nos.</td>\n          <td class="r">4</td>\n          <td class="r">200.00</td>\n          <td class="r">800.00</td>\n        </tr><tr>\n          <td class="c">21.7</td>\n          <td>Installation of Electrical insulating rubber mats as per PWD specification for electrical Works, ISI marked confirming to IS: 15652 /2006 with one side anti-skid aberration marks and pasting the mat with synthetic rubber adhesive as required. All as per pre-approved by Engineer in charge For additional technical parameters of products/ work, refer   Annexure &quot;A&quot; attached with this BSR as per latest IS 1562 :2006., 33 KV, 3 mm thick with proof voltage 36 KV / 3 min. and Break Down Voltage 65 KV</td>\n          <td class="c">Sq.m</td>\n          <td class="r">50</td>\n          <td class="r">150.00</td>\n          <td class="r">7,500.00</td>\n        </tr><tr><td class="c">22</td><td class="heading">LPBS</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c">22.1</td>\n          <td>Scope includes transportation of LPBS from store to site, fabrication of mounting stand/ work, erection, earthing, testing and commissioning  of LPBS. Any testing instruments/tools if required shall be in scope of sub-contractor.  Testing includes megger, any other test required at site shall be carried out by the sub-contractor. Scope also includes fabrication of structure steel  for mounting.</td>\n          <td class="c">Nos.</td>\n          <td class="r">10</td>\n          <td class="r">2,000.00</td>\n          <td class="r">20,000.00</td>\n        </tr><tr>\n          <td class="c">22.2</td>\n          <td>Scope includes transportation of LPBS cum power JB with PMU (PMU supply by JWIL Installation by Electrical sub contractor) , 6 nos. terminals suitable for 10 sq. mm cable from store to site, fabrication of mounting stand/ work, erection, earthing, testing and commissioning  of LPBS. Any testing instruments/tools if required shall be in scope of sub-contractor.  Testing includes megger, any other test required at site shall be carried out by the sub-contractor. Scope also includes fabrication of Structure steel  for mounting.</td>\n          <td class="c">No.</td>\n          <td class="r">6</td>\n          <td class="r">2,000.00</td>\n          <td class="r">12,000.00</td>\n        </tr><tr><td class="c">23</td><td class="heading">DG Set</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c"></td>\n          <td>Shifting from store to site, Installation testing and commissioning of diesel generation set of 62.5 KVA capacity including all associated accessories with AMF Panel</td>\n          <td class="c">Set</td>\n          <td class="r">2</td>\n          <td class="r">25,000.00</td>\n          <td class="r">50,000.00</td>\n        </tr><tr><td class="c">24</td><td class="heading">Battery Charger</td><td></td><td></td><td></td><td></td></tr><tr>\n          <td class="c"></td>\n          <td>Scope includes transportation of 110 VDC, 300 AH battery charger with VRLA/SMF battery bank and DC DB from store to site, fabrication work, erection, earthing, testing and commissioning. Testing &amp; instruments/tools if required shall be in scope of sub-contractor. Scope also includes fabrication of structure pedestals  for mounting shall also be fabricated by the sub-contractor.</td>\n          <td class="c">Set</td>\n          <td class="r">1</td>\n          <td class="r">1,200.00</td>\n          <td class="r">1,200.00</td>\n        </tr><tr>\n          <td class="c">26</td>\n          <td>Testing and relay setting of LT &amp; HT complete installation in presence of JWIL/client and required report preparation as per end client / CEIG guidelines.</td>\n          <td class="c">Lot</td>\n          <td class="r">1</td>\n          <td class="r">24,000.00</td>\n          <td class="r">24,000.00</td>\n        </tr><tr>\n          <td class="c">27</td>\n          <td>Liaisoning, getting Inspection &amp; safety clearance of LT &amp; HT complete electrical installation from electrical safety office (CEI). It will be the total responsibility of sub-contractor to obtain approval of entire electrical installation from electrical inspector. No extra expenses will be paid by us on this account.</td>\n          <td class="c">Lot</td>\n          <td class="r">1</td>\n          <td class="r">40,000.00</td>\n          <td class="r">40,000.00</td>\n        </tr><tr>\n          <td class="c">Note :</td>\n          <td>1) Refer Updated Technical Specification and Layout Drawings for intallation work details.</td>\n          <td class="c"></td>\n          <td class="r"></td>\n          <td class="r"></td>\n          <td class="r">52,75,305.00</td>\n        </tr><tr><td class="c"></td><td class="heading">2) Vendor to supply (Free of cost) complete consumables items for installation work.</td><td></td><td></td><td></td><td></td></tr><tr><td class="c"></td><td class="heading">3) After calibration of Instruments, Calibration certificates are required to be produced by agency.</td><td></td><td></td><td></td><td></td></tr>\n      <tr><td colspan="5" class="r b">Total Amount</td><td class="r b">1,05,50,610.00</td></tr>\n      <tr><td colspan="5" class="r b">CGST @ 9%</td><td class="r">9,49,554.90</td></tr>\n       <tr><td colspan="5" class="r b">SGST @ 9%</td><td class="r">9,49,554.90</td></tr>\n      <tr class="grand"><td colspan="5" class="r">Grand Total</td><td class="r">1,24,49,719.80</td></tr>\n    </tbody>\n  </table>\n  <div class="words"><span class="b">Amount in words:</span> Rupees One Crore Twenty Four Lakh Forty Nine Thousand Seven Hundred Nineteen and Eighty Paise Only</div>\n\n  <div class="footer">\n    <div class="sign">\n      <div class="b">For AMPERE ELECTRICALS</div>\n      <div class="space"></div>\n      <div>Authorised Signatory<br/>Berhampur, Ganjam, Odisha</div>\n    </div>\n  </div>\n</div></body></html>
\.


--
-- Data for Name: company_profile; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.company_profile (id, created_at, created_by, updated_at, updated_by, address_line1, address_line2, bank_account_name, bank_account_no, bank_branch, bank_name, company_name, email, gstin, ifsc_code, micr, pan, phone, signature_line, tagline, website) FROM stdin;
1	2026-12-07 13:11:15.056277+00	admin@hrms.local	2026-12-07 13:34:49.896884+00	admin@hrms.local	Regd. Office: Baidyanath Nagar, 1st Lane,	Berhampur, Ganjam. Pin-760010	AMPERE ELECTRICALS	120014927572	Berhampur Bijipur	Canara Bank	AMPERE ELECTRICALS	info@ampereelectricals.in	21AOTPC9958A1ZW	CNRB0002839	760015003	AOTPC9958A	+91 8688386229	Berhampur, Ganjam, Odisha	In the business of electrical materials supply & services	ampereelectricals.in
\.


--
-- Data for Name: departments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.departments (id, org_id, code, name, parent_department_id, head_employee_id, active, created_at, updated_at, created_by, updated_by) FROM stdin;
1	1	ENG	Engineering	\N	\N	t	2026-09-26 11:25:21.534098	2026-09-26 11:25:21.534098	admin@hrms.local	admin@hrms.local
2	1	PROJ	Projects	\N	\N	t	2026-12-08 06:45:56.340914	2026-12-08 06:45:56.340914	admin@hrms.local	admin@hrms.local
3	1	DES	Design	\N	\N	t	2026-12-08 06:45:58.389961	2026-12-08 06:45:58.389961	admin@hrms.local	admin@hrms.local
4	1	OM	Operations & Maintenance (O&M)	\N	\N	t	2026-12-08 06:46:00.420577	2026-12-08 06:46:00.420577	admin@hrms.local	admin@hrms.local
5	1	PROC	Procurement	\N	\N	t	2026-12-08 06:46:02.483498	2026-12-08 06:46:02.483498	admin@hrms.local	admin@hrms.local
6	1	SUP	Supply	\N	\N	t	2026-12-08 06:46:04.528974	2026-12-08 06:46:04.528974	admin@hrms.local	admin@hrms.local
\.


--
-- Data for Name: designations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.designations (id, org_id, code, name, grade_level, active, created_at, updated_at, created_by, updated_by) FROM stdin;
2	1	MGR	Manager	2	t	2026-11-24 15:41:05.336269	2026-11-24 15:41:05.336269	admin@hrms.local	admin@hrms.local
3	1	ENG	Engineer	\N	t	2026-11-24 15:41:49.220666	2026-11-24 15:41:49.220666	admin@hrms.local	admin@hrms.local
4	1	SUBC	sub-contractor	4	t	2026-11-24 15:47:04.118794	2026-11-24 15:47:04.118794	admin@hrms.local	admin@hrms.local
5	1	ADM	Admin	2	t	2026-11-24 15:47:34.857068	2026-11-24 15:47:34.857068	admin@hrms.local	admin@hrms.local
6	1	HR	Human resource	5	t	2026-11-24 15:48:05.866855	2026-11-24 15:48:05.866855	admin@hrms.local	admin@hrms.local
7	1	DR	Driver	7	t	2026-11-24 15:48:28.464158	2026-11-24 15:48:28.464158	admin@hrms.local	admin@hrms.local
8	1	SIC	Store-in charger	3	t	2026-11-24 15:48:51.719123	2026-11-24 15:48:51.719123	admin@hrms.local	admin@hrms.local
1	1	SDE	Software Engineer	3	f	2026-09-26 11:25:21.620674	2026-12-08 06:42:04.203316	admin@hrms.local	admin@hrms.local
\.


--
-- Data for Name: device_bindings; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.device_bindings (id, created_at, created_by, updated_at, updated_by, active, device_id, device_name, employee_id) FROM stdin;
\.


--
-- Data for Name: employee_documents; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.employee_documents (id, employee_id, document_type, document_name, storage_url, expiry_date, verified, created_at, updated_at, created_by, updated_by) FROM stdin;
\.


--
-- Data for Name: employee_status_history; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.employee_status_history (id, created_at, created_by, updated_at, updated_by, new_status, note, previous_status, employee_id) FROM stdin;
1	2026-11-24 14:44:40.428257+00	admin@hrms.local	2026-11-24 14:44:40.428257+00	admin@hrms.local	INACTIVE	test	ACTIVE	6
\.


--
-- Data for Name: employees; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.employees (id, user_id, employee_code, org_id, first_name, last_name, email, phone_number, date_of_birth, gender, department_id, designation_id, reporting_manager_id, date_of_joining, employment_type, status, photo_url, work_location, created_at, updated_at, created_by, updated_by, category, esic, uan, location_id, sub_location_id, aadhaar, annual_salary, bank_account_no, bank_name, daily_wage, father_name, ifsc_code, fixed_take_home) FROM stdin;
9	6	AE000007	1	Rakesh	Mohanty	rakesh.mohanty@testdata.local	9825988000	1995-09-17	Male	2	3	\N	2026-08-10	PERMANENT	ACTIVE	\N	Bhubaneswar	2026-12-08 06:57:58.150248	2026-12-08 06:57:58.239774	admin@hrms.local	admin@hrms.local	Skilled	5092891721	348610401483	1	1	760973163650	\N	9800899721476	State Bank of India	578.00	Mr. Mohanty	SBIN0001234	17500.00
10	7	AE000008	1	Sunita	Behera	sunita.behera@testdata.local	9866453983	2000-10-15	Female	5	5	\N	2026-08-10	PERMANENT	ACTIVE	\N	Bhubaneswar	2026-12-08 06:58:00.289953	2026-12-08 06:58:00.378048	admin@hrms.local	admin@hrms.local	Semi-skilled	2030509027	188537333228	1	4	414008222453	\N	1735789849005	Canara Bank	528.00	Mr. Behera	CNRB0002839	\N
11	8	AE000009	1	Debashis	Panda	debashis.panda@testdata.local	9870351650	1985-11-16	Male	3	3	\N	2026-08-10	PERMANENT	ACTIVE	\N	Bhubaneswar	2026-12-08 06:58:02.448167	2026-12-08 06:58:02.537327	admin@hrms.local	admin@hrms.local	Highly skilled	8212920593	534694604928	1	4	483332329916	\N	6284643639564	HDFC Bank	628.00	Mr. Panda	HDFC0001234	19800.00
2	\N	EMP002	1	satya	bhoi	satya@infy.com	965856886777	\N	\N	1	1	\N	2026-08-01	PERMANENT	ACTIVE	\N	bbsr	2026-09-26 11:48:37.226183	2026-09-26 11:48:37.226183	admin@hrms.local	admin@hrms.local	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
3	\N	AE000001	1	Satyabrata	Bhoi	BhoiSatyabrata@gmail.com		\N	\N	1	1	\N	2026-08-01	PERMANENT	ACTIVE	\N	bbsr	2026-11-23 09:19:47.957945	2026-11-23 09:19:47.957945	admin@hrms.local	admin@hrms.local	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
4	\N	AE000002	1	Satyabratatest	Bhoi	BhoiSatyabratatest@gmail.com		\N	\N	1	1	\N	2026-08-01	PERMANENT	ACTIVE	\N	bbsr	2026-11-23 09:37:42.256879	2026-11-23 09:37:42.256879	admin@hrms.local	admin@hrms.local	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
8	2	AE000006	1	Satyabrata1	Bhoi	BhoiSatyabrata11@gmail.com	9658568860	\N	\N	1	5	\N	2026-08-01	PERMANENT	ACTIVE	\N	Bhubaneswar	2026-11-24 16:17:27.508519	2026-11-24 17:15:29.089601	admin@hrms.local	admin@hrms.local	Skilled	8500019397	8500019397	1	4	128888288288	1200000.00	\N	\N	\N	\N	\N	\N
7	3	AE000005	1	Prabhat	dash	prasanjit.palai@test.com	9658568860	\N	\N	1	1	\N	2026-08-01	PERMANENT	ACTIVE	\N	Kolkata	2026-11-24 15:39:24.688248	2026-11-24 17:20:30.606581	admin@hrms.local	admin@hrms.local	Highly skilled	8500019397	8500019397	2	2	\N	\N	\N	\N	\N	\N	\N	\N
5	4	AE000003	1	Niroj	Kumar	niroj@gmail.com	123456789	\N	\N	1	3	\N	2026-08-01	PERMANENT	ACTIVE	\N	Bhubaneswar	2026-11-23 09:42:14.309574	2026-11-25 07:20:38.533667	admin@hrms.local	admin@hrms.local	Skilled	8500019397	8500019397	1	4	124554646456	1200000.00	\N	\N	\N	\N	\N	\N
6	5	AE000004	1	Niroj	Kumar	niroj1@gmail.com		\N	\N	1	1	\N	2026-08-01	PERMANENT	INACTIVE	\N	bbsr	2026-11-23 11:09:50.72612	2026-12-05 11:35:39.910955	admin@hrms.local	admin@hrms.local	Highly skilled	8500019397	8500019397	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1	1	EMP1001	1	Asha	Rao-Updated	asha.rao@hrms.local		\N	\N	1	1	\N	2024-01-15	PERMANENT	ACTIVE	\N	Bhubaneswar	2026-09-26 11:25:21.777817	2026-12-08 06:50:33.213803	admin@hrms.local	admin@hrms.local	Skilled	8500019397	8500019397	1	1	124554646456	1000000.00	\N	\N	\N	\N	\N	\N
12	9	AE000010	1	Anita	Sahoo	anita.sahoo@testdata.local	9860512102	1987-12-11	Female	6	6	\N	2026-08-17	PERMANENT	ACTIVE	\N	Kolkata	2026-12-08 06:58:04.602581	2026-12-08 06:58:04.690138	admin@hrms.local	admin@hrms.local	Semi-skilled	9975042689	420138550300	2	2	603746414556	\N	445118836253	ICICI Bank	528.00	Mr. Sahoo	ICIC0001234	\N
13	10	AE000011	1	Manoj	Das	manoj.das@testdata.local	9859505484	1996-08-14	Male	4	7	\N	2026-08-17	PERMANENT	ACTIVE	\N	Sambalpur	2026-12-08 06:58:06.743482	2026-12-08 06:58:06.827135	admin@hrms.local	admin@hrms.local	Unskilled	5684452978	743776808653	3	3	647842187045	\N	2058129137121	State Bank of India	478.00	Mr. Das	SBIN0001234	\N
14	11	AE000012	1	Priyanka	Nayak	priyanka.nayak@testdata.local	9867102035	2000-07-17	Female	1	3	\N	2026-08-24	PERMANENT	ACTIVE	\N	Sambalpur	2026-12-08 06:58:08.890542	2026-12-08 06:58:08.976627	admin@hrms.local	admin@hrms.local	Skilled	9698924284	942777916963	3	3	998202210718	\N	9217141418324	Canara Bank	578.00	Mr. Nayak	CNRB0002839	17900.00
15	12	AE000013	1	Subrat	Rout	subrat.rout@testdata.local	9899990712	1988-12-20	Male	2	4	\N	2026-08-24	PERMANENT	ACTIVE	\N	bhadrak	2026-12-08 06:58:11.044209	2026-12-08 06:58:11.126725	admin@hrms.local	admin@hrms.local	Skilled	7139267178	628892634684	4	5	352906169162	\N	8048893325852	HDFC Bank	578.00	Mr. Rout	HDFC0001234	\N
16	13	AE000014	1	Lopamudra	Mishra	lopamudra.mishra@testdata.local	9873002611	1993-09-13	Female	5	8	\N	2026-09-01	PERMANENT	ACTIVE	\N	Kolkata	2026-12-08 06:58:13.193851	2026-12-08 06:58:13.276514	admin@hrms.local	admin@hrms.local	Unskilled	9093651530	320903339992	2	2	109745435155	\N	2642957155669	ICICI Bank	478.00	Mr. Mishra	ICIC0001234	\N
17	14	AE000015	1	Bikash	Jena	bikash.jena@testdata.local	9897998874	1999-09-16	Male	4	7	\N	2026-09-01	PERMANENT	ACTIVE	\N	bhadrak	2026-12-08 06:58:15.33131	2026-12-08 06:58:15.412869	admin@hrms.local	admin@hrms.local	Semi-skilled	6153263126	635550844927	4	5	660350021205	\N	9821570305521	State Bank of India	528.00	Mr. Jena	SBIN0001234	\N
18	15	AE000016	1	Smita	Patra	smita.patra@testdata.local	9899106819	1986-05-11	Female	3	3	\N	2026-09-15	PERMANENT	ACTIVE	\N	Bhubaneswar	2026-12-08 06:58:17.449683	2026-12-08 06:58:17.531248	admin@hrms.local	admin@hrms.local	Highly skilled	4487089508	857797376975	1	1	962070882499	\N	9076513696256	Canara Bank	628.00	Mr. Patra	CNRB0002839	19500.00
\.


--
-- Data for Name: expense_claims; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.expense_claims (id, created_at, created_by, updated_at, updated_by, amount, category, decision_remarks, description, employee_id, finance_user_id, km_distance, manager_user_id, rate_per_km, receipt_url, status, travel_request_id, claim_date) FROM stdin;
2	2026-11-23 11:19:07.79185+00	admin@hrms.local	2026-11-23 11:19:20.488858+00	admin@hrms.local	100.00	ACCOMMODATION	\N	test	1	1	\N	1	\N	\N	FINANCE_APPROVED	\N	\N
1	2026-09-26 11:26:19.396403+00	admin@hrms.local	2026-11-25 06:49:19.74494+00	admin@hrms.local	1500.00	TRAVEL	\N	Client visit	1	1	\N	1	\N	\N	FINANCE_APPROVED	\N	\N
4	2026-11-25 16:59:11.811577+00	admin@hrms.local	2026-11-25 16:59:11.811577+00	admin@hrms.local	100.00	TRAVEL	\N	1000	1	\N	\N	\N	\N	\N	FINANCE_APPROVED	\N	2026-11-01
5	2026-12-05 11:45:42.921816+00	admin@hrms.local	2026-12-05 11:45:42.921816+00	admin@hrms.local	100.00	ACCOMMODATION	\N		1	\N	\N	\N	\N	\N	FINANCE_APPROVED	\N	2026-11-06
6	2026-09-04 18:30:00+00	testdata.seed	2026-09-06 18:30:00+00	testdata.seed	1850.00	TRAVEL	\N	Site visit Bhubaneswar to Cuttack	9	1	\N	3	\N	\N	PAID	\N	2026-09-05
7	2026-10-17 18:30:00+00	testdata.seed	2026-10-19 18:30:00+00	testdata.seed	2400.00	ACCOMMODATION	\N	Two nights at Kolkata site	9	1	\N	3	\N	\N	FINANCE_APPROVED	\N	2026-10-18
8	2026-11-19 18:30:00+00	testdata.seed	2026-11-21 18:30:00+00	testdata.seed	650.00	FOOD	\N	Team lunch during site inspection	9	\N	\N	\N	\N	\N	SUBMITTED	\N	2026-11-20
9	2026-09-24 18:30:00+00	testdata.seed	2026-09-26 18:30:00+00	testdata.seed	900.00	TRAVEL	\N	Local conveyance for vendor meeting	10	1	\N	3	\N	\N	PAID	\N	2026-09-25
10	2026-11-09 18:30:00+00	testdata.seed	2026-11-11 18:30:00+00	testdata.seed	1320.00	OFFICE_SUPPLIES	\N	Stationery and printer toner	10	\N	\N	3	\N	\N	MANAGER_APPROVED	\N	2026-11-10
11	2026-09-11 18:30:00+00	testdata.seed	2026-09-13 18:30:00+00	testdata.seed	2100.00	FUEL	\N	Fuel for site vehicle	11	1	\N	3	\N	\N	PAID	\N	2026-09-12
12	2026-10-29 18:30:00+00	testdata.seed	2026-10-31 18:30:00+00	testdata.seed	3200.00	TRAVEL	Bill not as per policy	Flight ticket without prior approval	11	\N	\N	3	\N	\N	REJECTED	\N	2026-10-30
13	2026-10-07 18:30:00+00	testdata.seed	2026-10-09 18:30:00+00	testdata.seed	4500.00	TRAINING	\N	Labour law compliance workshop	12	1	\N	3	\N	\N	FINANCE_APPROVED	\N	2026-10-08
14	2026-11-13 18:30:00+00	testdata.seed	2026-11-15 18:30:00+00	testdata.seed	780.00	TRAVEL	\N	Cab to Howrah office	12	\N	\N	\N	\N	\N	SUBMITTED	\N	2026-11-14
15	2026-09-17 18:30:00+00	testdata.seed	2026-09-19 18:30:00+00	testdata.seed	1500.00	FUEL	\N	Fuel for transport run	13	1	\N	3	\N	\N	PAID	\N	2026-09-18
16	2026-11-21 18:30:00+00	testdata.seed	2026-11-23 18:30:00+00	testdata.seed	1800.00	ACCOMMODATION	\N	Overnight stay at Sambalpur cluster	13	\N	\N	3	\N	\N	MANAGER_APPROVED	\N	2026-11-22
17	2026-10-02 18:30:00+00	testdata.seed	2026-10-04 18:30:00+00	testdata.seed	2650.00	TRAVEL	\N	Client visit travel	14	1	\N	3	\N	\N	PAID	\N	2026-10-03
18	2026-11-06 18:30:00+00	testdata.seed	2026-11-08 18:30:00+00	testdata.seed	480.00	FOOD	Bill not as per policy	No bill attached	14	\N	\N	3	\N	\N	REJECTED	\N	2026-11-07
19	2026-09-28 18:30:00+00	testdata.seed	2026-09-30 18:30:00+00	testdata.seed	1120.00	TRAVEL	\N	Bus fare for site survey	15	1	\N	3	\N	\N	FINANCE_APPROVED	\N	2026-09-29
20	2026-11-24 18:30:00+00	testdata.seed	2026-11-26 18:30:00+00	testdata.seed	950.00	OTHER	\N	Safety gear replacement	15	\N	\N	\N	\N	\N	SUBMITTED	\N	2026-11-25
21	2026-10-21 18:30:00+00	testdata.seed	2026-10-23 18:30:00+00	testdata.seed	640.00	OFFICE_SUPPLIES	\N	Store registers and files	16	1	\N	3	\N	\N	PAID	\N	2026-10-22
22	2026-10-13 18:30:00+00	testdata.seed	2026-10-15 18:30:00+00	testdata.seed	1750.00	FUEL	\N	Fuel for supply run	17	\N	\N	3	\N	\N	MANAGER_APPROVED	\N	2026-10-14
23	2026-11-17 18:30:00+00	testdata.seed	2026-11-19 18:30:00+00	testdata.seed	1380.00	TRAVEL	\N	Material pickup	17	\N	\N	\N	\N	\N	SUBMITTED	\N	2026-11-18
24	2026-10-26 18:30:00+00	testdata.seed	2026-10-28 18:30:00+00	testdata.seed	3800.00	TRAINING	\N	Design software certification	18	1	\N	3	\N	\N	PAID	\N	2026-10-27
25	2026-11-27 18:30:00+00	testdata.seed	2026-11-29 18:30:00+00	testdata.seed	2200.00	ACCOMMODATION	\N	Design review stay	18	\N	\N	\N	\N	\N	SUBMITTED	\N	2026-11-28
\.


--
-- Data for Name: faqs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.faqs (id, created_at, created_by, updated_at, updated_by, active, answer, category, question) FROM stdin;
\.


--
-- Data for Name: full_final_settlements; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.full_final_settlements (id, created_at, created_by, updated_at, updated_by, deductions, employee_id, gratuity, last_working_day, leave_encashment, net_payable, status) FROM stdin;
\.


--
-- Data for Name: geo_fences; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.geo_fences (id, created_at, created_by, updated_at, updated_by, active, latitude, longitude, name, radius_meters) FROM stdin;
\.


--
-- Data for Name: goals; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.goals (id, created_at, created_by, updated_at, updated_by, description, employee_id, goal_type, period, progress_pct, rating, status, target, title) FROM stdin;
1	2026-09-26 11:26:19.458951+00	admin@hrms.local	2026-11-20 09:54:03.884199+00	admin@hrms.local	\N	1	KPI	2026	100	\N	COMPLETED	Complete by Q3	Ship feature X
\.


--
-- Data for Name: holidays; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.holidays (id, created_at, created_by, updated_at, updated_by, holiday_date, name, optional) FROM stdin;
3	2026-11-25 15:33:16.793044+00	admin@hrms.local	2026-11-25 15:33:16.793044+00	admin@hrms.local	2026-01-26	Republic Day	f
4	2026-11-25 15:33:16.813575+00	admin@hrms.local	2026-11-25 15:33:16.813575+00	admin@hrms.local	2026-03-04	Holi	f
5	2026-11-25 15:33:16.830095+00	admin@hrms.local	2026-11-25 15:33:16.830095+00	admin@hrms.local	2026-07-16	Rath Yatra	f
6	2026-11-25 15:33:16.845099+00	admin@hrms.local	2026-11-25 15:33:16.845099+00	admin@hrms.local	2026-08-15	Independence Day	f
7	2026-11-25 15:33:16.859611+00	admin@hrms.local	2026-11-25 15:33:16.859611+00	admin@hrms.local	2026-10-02	Gandhi Jayanti	f
8	2026-11-25 15:33:16.879942+00	admin@hrms.local	2026-11-25 15:33:16.879942+00	admin@hrms.local	2026-11-08	Diwali	f
\.


--
-- Data for Name: inventory_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.inventory_items (id, created_at, created_by, updated_at, updated_by, active, category, item_code, location_id, name, notes, quantity_on_hand, reorder_level, unit) FROM stdin;
9	2026-11-25 16:33:16.488803+00	admin@hrms.local	2026-11-25 16:33:16.913271+00	admin@hrms.local	t	Safety	INV-0009	1	Safety Helmet	\N	10.00	15.00	Nos
10	2026-11-25 16:33:16.503822+00	admin@hrms.local	2026-11-25 16:33:16.943299+00	admin@hrms.local	t	Safety	INV-0010	1	Rubber Insulated Gloves	\N	32.00	10.00	Pair
2	2026-11-25 16:33:16.355162+00	admin@hrms.local	2026-11-25 16:33:16.617454+00	admin@hrms.local	t	Electrical	INV-0002	1	Copper Cable 2.5 sq mm (FR)	\N	250.00	300.00	Mtr
3	2026-11-25 16:33:16.378174+00	admin@hrms.local	2026-11-25 16:33:16.65549+00	admin@hrms.local	t	Electrical	INV-0003	1	Copper Cable 4 sq mm (FR)	\N	450.00	200.00	Mtr
11	2026-11-25 16:33:16.52035+00	admin@hrms.local	2026-11-25 16:33:16.97332+00	admin@hrms.local	t	Electrical	INV-0011	2	LED Bulb 9W	\N	210.00	50.00	Nos
6	2026-11-25 16:33:16.435751+00	admin@hrms.local	2026-11-25 16:33:16.992848+00	admin@hrms.local	t	Consumable	INV-0006	1	PVC Insulation Tape	\N	28.00	40.00	Roll
4	2026-11-25 16:33:16.398701+00	admin@hrms.local	2026-11-25 16:33:16.704539+00	admin@hrms.local	t	Electrical	INV-0004	1	MCB 32A Double Pole	\N	50.00	20.00	Nos
5	2026-11-25 16:33:16.418231+00	admin@hrms.local	2026-11-25 16:33:16.734592+00	admin@hrms.local	t	Electrical	INV-0005	1	PVC Conduit Pipe 25 mm	\N	180.00	50.00	Nos
7	2026-11-25 16:33:16.454273+00	admin@hrms.local	2026-11-25 16:33:16.802646+00	admin@hrms.local	t	Consumable	INV-0007	1	Nylon Cable Ties 300 mm	\N	80.00	25.00	Pack
8	2026-11-25 16:33:16.470282+00	admin@hrms.local	2026-11-25 16:33:16.873225+00	admin@hrms.local	t	Spares	INV-0008	3	Motor Bearing 6205	\N	25.00	10.00	Nos
\.


--
-- Data for Name: inventory_transactions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.inventory_transactions (id, created_at, created_by, updated_at, updated_by, balance_after, employee_id, item_id, notes, quantity_change, reference, type) FROM stdin;
3	2026-11-25 16:33:16.558395+00	admin@hrms.local	2026-11-25 16:33:16.558395+00	admin@hrms.local	1000.00	\N	2	\N	1000.00	PO-2026-114	STOCK_IN
4	2026-11-25 16:33:16.590924+00	admin@hrms.local	2026-11-25 16:33:16.590924+00	admin@hrms.local	550.00	5	2	Cluster IX wiring	-450.00	\N	ISSUE
5	2026-11-25 16:33:16.613449+00	admin@hrms.local	2026-11-25 16:33:16.613449+00	admin@hrms.local	250.00	8	2	Panel room wiring	-300.00	\N	ISSUE
6	2026-11-25 16:33:16.635487+00	admin@hrms.local	2026-11-25 16:33:16.635487+00	admin@hrms.local	600.00	\N	3	\N	600.00	PO-2026-114	STOCK_IN
7	2026-11-25 16:33:16.653492+00	admin@hrms.local	2026-11-25 16:33:16.653492+00	admin@hrms.local	450.00	7	3	Motor feeder	-150.00	\N	ISSUE
8	2026-11-25 16:33:16.670011+00	admin@hrms.local	2026-11-25 16:33:16.670011+00	admin@hrms.local	120.00	\N	4	\N	120.00	PO-2026-121	STOCK_IN
9	2026-11-25 16:33:16.688017+00	admin@hrms.local	2026-11-25 16:33:16.688017+00	admin@hrms.local	80.00	5	4	DB installation	-40.00	\N	ISSUE
10	2026-11-25 16:33:16.702539+00	admin@hrms.local	2026-11-25 16:33:16.702539+00	admin@hrms.local	50.00	8	4	Panel commissioning	-30.00	\N	ISSUE
11	2026-11-25 16:33:16.717544+00	admin@hrms.local	2026-11-25 16:33:16.717544+00	admin@hrms.local	300.00	\N	5	\N	300.00	PO-2026-130	STOCK_IN
12	2026-11-25 16:33:16.73259+00	admin@hrms.local	2026-11-25 16:33:16.73259+00	admin@hrms.local	180.00	5	5	Conduit run	-120.00	\N	ISSUE
13	2026-11-25 16:33:16.748599+00	admin@hrms.local	2026-11-25 16:33:16.748599+00	admin@hrms.local	200.00	\N	6	\N	200.00	PO-2026-130	STOCK_IN
14	2026-11-25 16:33:16.765119+00	admin@hrms.local	2026-11-25 16:33:16.765119+00	admin@hrms.local	30.00	8	6	Site consumption	-170.00	\N	ISSUE
15	2026-11-25 16:33:16.783127+00	admin@hrms.local	2026-11-25 16:33:16.783127+00	admin@hrms.local	100.00	\N	7	\N	100.00	PO-2026-131	STOCK_IN
16	2026-11-25 16:33:16.800645+00	admin@hrms.local	2026-11-25 16:33:16.800645+00	admin@hrms.local	80.00	7	7	Cable dressing	-20.00	\N	ISSUE
17	2026-11-25 16:33:16.823169+00	admin@hrms.local	2026-11-25 16:33:16.823169+00	admin@hrms.local	30.00	\N	8	\N	30.00	PO-2026-140	STOCK_IN
18	2026-11-25 16:33:16.840696+00	admin@hrms.local	2026-11-25 16:33:16.840696+00	admin@hrms.local	24.00	7	8	Pump motor overhaul	-6.00	\N	ISSUE
19	2026-11-25 16:33:16.870227+00	admin@hrms.local	2026-11-25 16:33:16.870227+00	admin@hrms.local	25.00	7	8	One was the wrong size	1.00	\N	RETURN
20	2026-11-25 16:33:16.884746+00	admin@hrms.local	2026-11-25 16:33:16.884746+00	admin@hrms.local	60.00	\N	9	\N	60.00	PO-2026-099	STOCK_IN
21	2026-11-25 16:33:16.898748+00	admin@hrms.local	2026-11-25 16:33:16.898748+00	admin@hrms.local	48.00	5	9	New site crew	-12.00	\N	ISSUE
22	2026-11-25 16:33:16.91226+00	admin@hrms.local	2026-11-25 16:33:16.91226+00	admin@hrms.local	10.00	8	9	Contract labour batch	-38.00	\N	ISSUE
23	2026-11-25 16:33:16.926785+00	admin@hrms.local	2026-11-25 16:33:16.926785+00	admin@hrms.local	40.00	\N	10	\N	40.00	PO-2026-099	STOCK_IN
24	2026-11-25 16:33:16.94079+00	admin@hrms.local	2026-11-25 16:33:16.94079+00	admin@hrms.local	32.00	7	10	Live panel work	-8.00	\N	ISSUE
25	2026-11-25 16:33:16.957311+00	admin@hrms.local	2026-11-25 16:33:16.957311+00	admin@hrms.local	300.00	\N	11	\N	300.00	PO-2026-150	STOCK_IN
26	2026-11-25 16:33:16.971318+00	admin@hrms.local	2026-11-25 16:33:16.971318+00	admin@hrms.local	210.00	3	11	Office lighting	-90.00	\N	ISSUE
27	2026-11-25 16:33:16.990848+00	admin@hrms.local	2026-11-25 16:33:16.990848+00	admin@hrms.local	28.00	\N	6	Stock-take: 2 rolls damaged by water	-2.00	\N	ADJUSTMENT
\.


--
-- Data for Name: invoice_sequences; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.invoice_sequences (prefix, last_number) FROM stdin;
AE/KI/26-27	5
AE/MMEIL/26-27	5
\.


--
-- Data for Name: leave_balances; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.leave_balances (id, created_at, created_by, updated_at, updated_by, employee_id, entitled, leave_type_id, leave_year, used) FROM stdin;
1	2026-09-26 11:27:46.713+00	admin@hrms.local	2026-11-25 07:01:31.27006+00	admin@hrms.local	1	12	1	2026	11
2	2026-11-25 07:11:57.955227+00	BhoiSatyabrata11@gmail.com	2026-11-25 07:19:24.43445+00	admin@hrms.local	8	12	1	2026	2
3	2026-11-25 07:18:00.801231+00	prasanjit.palai@test.com	2026-11-25 07:19:25.790953+00	admin@hrms.local	7	12	1	2026	2
4	2026-11-25 07:22:05.540581+00	niroj@gmail.com	2026-11-25 15:16:49.325114+00	admin@hrms.local	5	12	1	2026	1
5	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	9	12	1	2026	2
6	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	9	12	2	2026	2
7	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	10	12	1	2026	3
8	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	10	12	2	2026	0
9	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	11	12	1	2026	0
10	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	11	12	2	2026	1
11	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	12	12	1	2026	0
12	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	12	12	2	2026	0
13	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	13	12	1	2026	0
14	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	13	12	2	2026	2
15	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	14	12	1	2026	2
16	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	14	12	2	2026	0
17	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	15	12	1	2026	2
18	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	15	12	2	2026	0
19	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	16	12	1	2026	0
20	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	16	12	2	2026	2
21	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	17	12	1	2026	1
22	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	17	12	2	2026	0
23	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	18	12	1	2026	2
24	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	18	12	2	2026	0
\.


--
-- Data for Name: leave_requests; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.leave_requests (id, created_at, created_by, updated_at, updated_by, approver_user_id, decision_remarks, employee_id, end_date, leave_type_id, reason, start_date, status, total_days) FROM stdin;
1	2026-09-26 11:27:46.718519+00	admin@hrms.local	2026-09-26 11:27:46.785591+00	admin@hrms.local	1	ok	1	2026-10-02	1	Personal	2026-10-01	APPROVED	2
2	2026-11-23 11:24:59.829218+00	admin@hrms.local	2026-11-23 11:25:06.316913+00	admin@hrms.local	1	\N	1	2026-11-24	1		2026-11-24	APPROVED	1
3	2026-11-24 17:50:18.91408+00	admin@hrms.local	2026-11-25 06:52:45.842289+00	admin@hrms.local	1	\N	1	2026-11-26	1	test	2026-11-25	APPROVED	2
4	2026-11-25 06:59:15.032461+00	admin@hrms.local	2026-11-25 06:59:15.052988+00	admin@hrms.local	1	Auto-approved: Super Admin leave	1	2026-12-02	1		2026-11-30	APPROVED	3
5	2026-11-25 07:01:31.262062+00	admin@hrms.local	2026-11-25 07:01:31.27006+00	admin@hrms.local	1	Auto-approved: Super Admin leave	1	2026-12-05	1	test	2026-12-03	APPROVED	3
6	2026-11-25 07:11:57.964254+00	BhoiSatyabrata11@gmail.com	2026-11-25 07:19:24.43445+00	admin@hrms.local	1	\N	8	2026-11-27	1	test	2026-11-26	APPROVED	2
7	2026-11-25 07:18:04.749566+00	prasanjit.palai@test.com	2026-11-25 07:19:25.789952+00	admin@hrms.local	1	\N	7	2026-11-28	1	test	2026-11-27	APPROVED	2
8	2026-11-25 07:22:05.542583+00	niroj@gmail.com	2026-11-25 15:16:49.319587+00	admin@hrms.local	1	\N	5	2026-11-24	1	test	2026-11-24	APPROVED	1
9	2026-09-15 18:30:00+00	testdata.seed	2026-09-17 18:30:00+00	testdata.seed	1	\N	9	2026-09-22	1	Family function	2026-09-21	APPROVED	2
10	2026-11-10 18:30:00+00	testdata.seed	2026-11-12 18:30:00+00	testdata.seed	1	\N	9	2026-11-17	2	Fever	2026-11-16	APPROVED	2
11	2026-10-06 18:30:00+00	testdata.seed	2026-10-08 18:30:00+00	testdata.seed	1	\N	10	2026-10-14	1	Travel to hometown	2026-10-12	APPROVED	3
12	2026-12-08 18:30:00+00	testdata.seed	2026-12-10 18:30:00+00	testdata.seed	\N	\N	10	2026-12-15	1	Personal work	2026-12-14	PENDING	2
13	2026-10-20 18:30:00+00	testdata.seed	2026-10-22 18:30:00+00	testdata.seed	1	\N	11	2026-10-26	2	Doctor appointment	2026-10-26	APPROVED	1
14	2026-09-03 18:30:00+00	testdata.seed	2026-09-05 18:30:00+00	testdata.seed	1	Rejected - not enough cover	12	2026-09-10	1	Short notice during project handover	2026-09-09	REJECTED	2
15	2026-10-27 18:30:00+00	testdata.seed	2026-10-29 18:30:00+00	testdata.seed	1	\N	12	2026-11-04	3	Extended personal leave	2026-11-02	APPROVED	3
16	2026-10-13 18:30:00+00	testdata.seed	2026-10-15 18:30:00+00	testdata.seed	1	\N	13	2026-10-20	2	Stomach infection	2026-10-19	APPROVED	2
17	2026-12-15 18:30:00+00	testdata.seed	2026-12-17 18:30:00+00	testdata.seed	\N	\N	13	2026-12-23	1	Wedding	2026-12-21	PENDING	3
18	2026-09-22 18:30:00+00	testdata.seed	2026-09-24 18:30:00+00	testdata.seed	1	\N	14	2026-09-29	1	Festival	2026-09-28	APPROVED	2
19	2026-11-17 18:30:00+00	testdata.seed	2026-11-19 18:30:00+00	testdata.seed	\N	\N	14	2026-11-23	1	Plans changed	2026-11-23	CANCELLED	1
20	2026-11-06 18:30:00+00	testdata.seed	2026-11-08 18:30:00+00	testdata.seed	1	\N	15	2026-11-13	1	House shifting	2026-11-12	APPROVED	2
21	2026-09-29 18:30:00+00	testdata.seed	2026-10-01 18:30:00+00	testdata.seed	1	\N	16	2026-10-06	2	Viral fever	2026-10-05	APPROVED	2
22	2026-09-08 18:30:00+00	testdata.seed	2026-09-10 18:30:00+00	testdata.seed	1	\N	17	2026-09-14	1	Bank work	2026-09-14	APPROVED	1
23	2026-11-20 18:30:00+00	testdata.seed	2026-11-22 18:30:00+00	testdata.seed	\N	\N	17	2026-11-27	1	Family trip	2026-11-26	PENDING	2
24	2026-10-09 18:30:00+00	testdata.seed	2026-10-11 18:30:00+00	testdata.seed	1	\N	18	2026-10-16	1	Sister's wedding	2026-10-15	APPROVED	2
\.


--
-- Data for Name: leave_types; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.leave_types (id, created_at, created_by, updated_at, updated_by, active, code, max_per_year, name, paid) FROM stdin;
1	2026-09-26 11:27:46.629426+00	admin@hrms.local	2026-09-26 11:27:46.629426+00	admin@hrms.local	t	CL	12	Casual Leave	t
2	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	t	SL	12	Sick Leave	t
3	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	t	LWP	30	Leave Without Pay	f
\.


--
-- Data for Name: locations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.locations (id, created_at, created_by, updated_at, updated_by, active, name, org_id) FROM stdin;
2	2026-11-24 15:04:10.344482+00	admin@hrms.local	2026-11-24 15:04:10.344482+00	admin@hrms.local	t	Kolkata	1
3	2026-11-24 15:20:07.200687+00	admin@hrms.local	2026-11-24 15:20:07.200687+00	admin@hrms.local	t	Sambalpur	1
1	2026-11-24 15:04:10.256392+00	admin@hrms.local	2026-11-24 15:26:17.362392+00	admin@hrms.local	t	Bhubaneswar	1
4	2026-12-05 11:36:41.973816+00	admin@hrms.local	2026-12-05 11:36:41.973816+00	admin@hrms.local	t	bhadrak	1
\.


--
-- Data for Name: login_history; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.login_history (id, user_id, login_identifier, login_method, status, failure_reason, ip_address, user_agent, event_time) FROM stdin;
1	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9444	2026-09-26 11:24:58.466891
2	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9444	2026-09-26 11:25:07.528151
3	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9444	2026-09-26 11:42:27.292051
4	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.138.0 Chrome/148.0.7778.280 Electron/42.10.0 Safari/537.36	2026-09-26 11:47:27.134096
5	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36 Edg/154.0.0.0	2026-09-26 11:48:07.503882
6	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9444	2026-09-26 11:52:11.247801
7	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9444	2026-09-26 11:52:35.492796
8	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9444	2026-09-26 12:06:13.253113
9	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9444	2026-09-26 12:09:42.778407
10	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-20 09:37:02.139287
11	1	admin@hrms.local	EMAIL	SUCCESS	\N	127.0.0.1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-20 09:40:35.002522
12	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-20 09:40:51.290065
13	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0	2026-11-20 09:45:48.568863
14	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-11-23 05:16:53.664824
15	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-24 14:43:50.867042
16	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-24 15:04:09.849161
17	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36	2026-11-24 15:04:41.991878
18	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-24 15:18:39.895035
19	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-24 15:19:19.666633
20	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-24 16:15:28.256585
21	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-24 16:31:13.399062
22	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-24 16:42:30.461667
23	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-11-24 17:08:48.435518
24	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-24 17:10:16.674779
25	2	AE000006	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36	2026-11-24 17:15:55.092893
27	3	AE000005	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-11-24 17:21:23.082234
28	3	AE000005	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-11-24 17:22:17.879965
29	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-11-24 17:25:30.848455
30	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-24 17:49:06.430897
31	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36	2026-11-24 17:49:19.82016
32	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-24 18:21:32.00657
33	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-24 18:24:37.495323
34	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 06:58:43.952494
35	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36	2026-11-25 07:01:11.7933
36	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 07:07:53.347367
37	2	AE000006	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-11-25 07:08:17.933735
77	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Python-urllib/3.13	2026-12-07 13:34:45.79574
38	2	AE000006	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-11-25 07:09:04.041062
39	2	AE000006	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 07:13:12.064695
40	3	AE000005	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-11-25 07:15:45.573027
41	3	AE000005	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-11-25 07:16:46.070226
42	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-11-25 07:18:28.576587
43	4	AE000003	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-11-25 07:20:58.346327
44	4	AE000003	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-11-25 07:21:31.571164
45	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-11-25 07:26:54.236942
48	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-11-25 08:26:11.679396
49	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-11-25 10:31:30.743324
50	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 10:33:36.766524
51	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 10:34:15.468822
52	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 10:45:57.777977
53	2	AE000006	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 10:45:58.934538
54	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 15:30:52.49582
55	2	AE000006	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 15:30:52.925328
56	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 15:31:09.119264
57	2	AE000006	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 15:31:09.23972
58	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 15:31:19.189143
59	2	AE000006	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 15:31:19.29223
60	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 15:33:16.756994
61	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 16:26:57.864396
62	2	AE000006	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 16:26:58.192684
63	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 16:29:52.91869
64	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 16:32:44.757483
65	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 16:33:15.584592
66	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 16:33:28.643025
67	2	AE000006	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 16:57:36.286011
68	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 16:57:36.636708
70	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-25 17:15:28.697188
71	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-26 06:43:52.318623
72	2	AE000006	EMPLOYEE_ID	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711	2026-11-26 06:43:52.887301
73	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-12-01 06:28:15.216435
74	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Python-urllib/3.13	2026-12-07 13:10:31.913484
75	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2026-12-07 13:16:21.38572
76	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36	2026-12-07 13:23:55.817019
78	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36	2026-12-07 13:35:11.073123
79	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Python-urllib/3.13	2026-12-07 14:06:50.541956
80	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36	2026-12-07 14:07:16.729401
81	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Python-urllib/3.13	2026-12-08 05:02:55.517144
82	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Python-urllib/3.13	2026-12-08 05:03:15.147221
83	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36	2026-12-08 05:03:54.503559
84	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36	2026-12-08 05:08:46.184345
85	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36	2026-12-08 05:39:32.469773
86	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Python-urllib/3.13	2026-12-08 05:49:54.996599
87	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Python-urllib/3.13	2026-12-08 05:54:57.67786
88	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36	2026-12-08 06:11:00.833996
89	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Python-urllib/3.13	2026-12-08 06:31:09.427521
90	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36	2026-12-08 06:31:29.540104
91	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Python-urllib/3.13	2026-12-08 06:45:52.255504
92	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36	2026-12-08 06:50:28.018275
93	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Python-urllib/3.13	2026-12-08 06:51:41.076207
94	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Python-urllib/3.13	2026-12-08 06:57:54.037425
95	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Python-urllib/3.13	2026-12-08 06:59:38.820225
96	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Python-urllib/3.13	2026-12-08 07:00:42.766035
97	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Python-urllib/3.13	2026-12-08 08:43:55.638119
98	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36	2026-12-08 08:50:11.219036
99	1	admin@hrms.local	EMAIL	SUCCESS	\N	0:0:0:0:0:0:0:1	Python-urllib/3.13	2026-12-08 09:13:32.622645
\.


--
-- Data for Name: offers; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.offers (id, created_at, created_by, updated_at, updated_by, candidate_id, department_id, designation_id, joining_date, offer_letter_url, offered_ctc, status) FROM stdin;
\.


--
-- Data for Name: organizations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.organizations (id, code, name, country, city, address, active, created_at, updated_at, created_by, updated_by) FROM stdin;
1	ORG001	Deere HRMS Demo Org	USA	Moline	\N	t	2026-09-26 11:03:51.477509	2026-09-26 11:03:51.477509	system	system
\.


--
-- Data for Name: payroll_runs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.payroll_runs (id, created_at, created_by, updated_at, updated_by, run_month, payslip_count, status, total_net, run_year) FROM stdin;
1	2026-09-26 11:26:19.634964+00	admin@hrms.local	2026-09-26 11:26:19.639966+00	admin@hrms.local	9	10	PROCESSED	126265.27	2026
3	2026-12-08 06:58:38.295922+00	testdata.seed	2026-12-08 06:58:38.295922+00	testdata.seed	10	10	PAID	127741.05	2026
2	2026-11-25 10:35:55.384977+00	admin@hrms.local	2026-11-25 10:35:55.395984+00	admin@hrms.local	11	10	PROCESSED	127532.26	2026
\.


--
-- Data for Name: payslips; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.payslips (id, created_at, created_by, updated_at, updated_by, allowances, basic, bonus, employee_id, gross_earnings, hra, run_month, net_pay, other_deductions, overtime_pay, pf, run_id, status, tax, total_deductions, run_year) FROM stdin;
1	2026-09-30 00:00:00+00	testdata.seed	2026-09-30 00:00:00+00	testdata.seed	3631.77	8716.43	726.08	9	16912.62	2178.87	9	14279.98	0.00	1659.47	1045.97	1	PAID	1586.67	2632.64	2026
2	2026-09-30 00:00:00+00	testdata.seed	2026-09-30 00:00:00+00	testdata.seed	3260.40	7825.15	651.83	10	15416.47	1956.05	9	13029.70	0.00	1723.04	939.02	1	PAID	1447.75	2386.77	2026
3	2026-09-30 00:00:00+00	testdata.seed	2026-09-30 00:00:00+00	testdata.seed	3673.80	8817.30	734.48	11	16749.45	2204.10	9	14122.23	0.00	1319.77	1058.08	1	PAID	1569.14	2627.22	2026
4	2026-09-30 00:00:00+00	testdata.seed	2026-09-30 00:00:00+00	testdata.seed	3260.40	7825.15	651.83	12	15268.49	1956.05	9	12896.52	0.00	1575.06	939.02	1	PAID	1432.95	2371.97	2026
5	2026-09-30 00:00:00+00	testdata.seed	2026-09-30 00:00:00+00	testdata.seed	2744.52	6587.02	548.70	13	12863.18	1646.53	9	10865.47	0.00	1336.41	790.44	1	PAID	1207.27	1997.71	2026
6	2026-09-30 00:00:00+00	testdata.seed	2026-09-30 00:00:00+00	testdata.seed	3506.53	8415.87	701.04	14	15851.98	2103.73	9	13357.87	0.00	1124.81	1009.90	1	PAID	1484.21	2494.11	2026
7	2026-09-30 00:00:00+00	testdata.seed	2026-09-30 00:00:00+00	testdata.seed	3631.77	8716.43	726.08	15	17246.47	2178.87	9	14580.45	0.00	1993.32	1045.97	1	PAID	1620.05	2666.02	2026
8	2026-09-30 00:00:00+00	testdata.seed	2026-09-30 00:00:00+00	testdata.seed	3107.00	7457.00	621.17	16	14031.49	1864.00	9	11822.98	0.00	982.32	894.84	1	PAID	1313.67	2208.51	2026
9	2026-09-30 00:00:00+00	testdata.seed	2026-09-30 00:00:00+00	testdata.seed	3203.20	7687.87	640.40	17	14491.80	1921.73	9	12212.33	0.00	1038.60	922.54	1	PAID	1356.93	2279.47	2026
10	2026-09-30 00:00:00+00	testdata.seed	2026-09-30 00:00:00+00	testdata.seed	2449.20	5878.20	489.65	18	10813.98	1469.40	9	9097.74	0.00	527.53	705.38	1	PAID	1010.86	1716.24	2026
11	2026-10-31 00:00:00+00	testdata.seed	2026-10-31 00:00:00+00	testdata.seed	3211.63	7708.08	642.08	9	14753.52	1926.81	10	12445.69	0.00	1264.92	924.97	3	PAID	1382.86	2307.83	2026
12	2026-10-31 00:00:00+00	testdata.seed	2026-10-31 00:00:00+00	testdata.seed	3155.23	7572.73	630.81	10	14641.27	1892.95	10	12359.29	0.00	1389.55	908.73	3	PAID	1373.25	2281.98	2026
13	2026-10-31 00:00:00+00	testdata.seed	2026-10-31 00:00:00+00	testdata.seed	3686.97	8848.90	737.11	11	17020.77	2212.00	10	14363.01	0.00	1535.79	1061.87	3	PAID	1595.89	2657.76	2026
14	2026-10-31 00:00:00+00	testdata.seed	2026-10-31 00:00:00+00	testdata.seed	2989.16	7174.16	597.61	12	13675.21	1793.32	10	11532.88	0.00	1120.96	860.90	3	PAID	1281.43	2142.33	2026
15	2026-10-31 00:00:00+00	testdata.seed	2026-10-31 00:00:00+00	testdata.seed	2706.10	6494.81	541.02	13	12142.91	1623.48	10	10227.18	0.00	777.50	779.38	3	PAID	1136.35	1915.73	2026
16	2026-10-31 00:00:00+00	testdata.seed	2026-10-31 00:00:00+00	testdata.seed	3514.61	8435.26	702.66	14	16212.95	2108.58	10	13680.65	0.00	1451.84	1012.23	3	PAID	1520.07	2532.30	2026
17	2026-10-31 00:00:00+00	testdata.seed	2026-10-31 00:00:00+00	testdata.seed	3514.61	8435.26	702.66	15	16408.96	2108.58	10	13857.06	0.00	1647.85	1012.23	3	PAID	1539.67	2551.90	2026
18	2026-10-31 00:00:00+00	testdata.seed	2026-10-31 00:00:00+00	testdata.seed	3006.77	7216.45	601.13	16	13891.10	1803.87	10	11722.62	0.00	1262.88	865.97	3	PAID	1302.51	2168.48	2026
19	2026-10-31 00:00:00+00	testdata.seed	2026-10-31 00:00:00+00	testdata.seed	3155.23	7572.73	630.81	17	14652.19	1892.95	10	12369.11	0.00	1400.47	908.73	3	PAID	1374.35	2283.08	2026
20	2026-10-31 00:00:00+00	testdata.seed	2026-10-31 00:00:00+00	testdata.seed	3884.48	9322.95	776.60	18	17989.37	2330.50	10	15183.56	0.00	1674.84	1118.75	3	PAID	1687.06	2805.81	2026
21	2026-11-30 00:00:00+00	testdata.seed	2026-11-30 00:00:00+00	testdata.seed	3506.53	8415.87	701.04	9	16384.72	2103.73	11	13837.34	0.00	1657.55	1009.90	2	GENERATED	1537.48	2547.38	2026
22	2026-11-30 00:00:00+00	testdata.seed	2026-11-30 00:00:00+00	testdata.seed	3146.00	7550.58	628.96	10	14904.58	1887.42	11	12598.66	0.00	1691.62	906.07	2	GENERATED	1399.85	2305.92	2026
23	2026-11-30 00:00:00+00	testdata.seed	2026-11-30 00:00:00+00	testdata.seed	3401.67	8164.17	680.08	11	15283.72	2040.83	11	12873.62	0.00	996.97	979.70	2	GENERATED	1430.40	2410.10	2026
24	2026-11-30 00:00:00+00	testdata.seed	2026-11-30 00:00:00+00	testdata.seed	2802.80	6726.88	560.35	12	12728.84	1681.52	11	10729.45	0.00	957.29	807.23	2	GENERATED	1192.16	1999.39	2026
25	2026-11-30 00:00:00+00	testdata.seed	2026-11-30 00:00:00+00	testdata.seed	2899.87	6959.87	579.76	13	13373.78	1739.73	11	11284.74	0.00	1194.55	835.18	2	GENERATED	1253.86	2089.04	2026
26	2026-11-30 00:00:00+00	testdata.seed	2026-11-30 00:00:00+00	testdata.seed	3569.15	8566.15	713.56	14	16979.32	2141.30	11	14356.24	0.00	1989.16	1027.94	2	GENERATED	1595.14	2623.08	2026
27	2026-11-30 00:00:00+00	testdata.seed	2026-11-30 00:00:00+00	testdata.seed	3569.15	8566.15	713.56	15	16459.04	2141.30	11	13887.99	0.00	1468.88	1027.94	2	GENERATED	1543.11	2571.05	2026
28	2026-11-30 00:00:00+00	testdata.seed	2026-11-30 00:00:00+00	testdata.seed	2899.87	6959.87	579.76	16	13809.89	1739.73	11	11677.24	0.00	1630.66	835.18	2	GENERATED	1297.47	2132.65	2026
29	2026-11-30 00:00:00+00	testdata.seed	2026-11-30 00:00:00+00	testdata.seed	2917.20	7001.45	583.22	17	13057.64	1750.15	11	10995.72	0.00	805.62	840.17	2	GENERATED	1221.75	2061.92	2026
30	2026-11-30 00:00:00+00	testdata.seed	2026-11-30 00:00:00+00	testdata.seed	3945.93	9470.43	788.89	18	18126.74	2367.37	11	15291.26	0.00	1554.12	1136.45	2	GENERATED	1699.03	2835.48	2026
\.


--
-- Data for Name: performance_reviews; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.performance_reviews (id, created_at, created_by, updated_at, updated_by, employee_id, improvements, period, rating, reviewer_user_id, status, strengths) FROM stdin;
\.


--
-- Data for Name: permissions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.permissions (id, code, description, created_at, updated_at, created_by, updated_by) FROM stdin;
1	EMPLOYEE_READ	EMPLOYEE READ	2026-09-26 11:03:51.353094	2026-09-26 11:03:51.353094	system	system
2	EMPLOYEE_WRITE	EMPLOYEE WRITE	2026-09-26 11:03:51.381614	2026-09-26 11:03:51.381614	system	system
3	DEPARTMENT_READ	DEPARTMENT READ	2026-09-26 11:03:51.38462	2026-09-26 11:03:51.38462	system	system
4	DEPARTMENT_WRITE	DEPARTMENT WRITE	2026-09-26 11:03:51.386621	2026-09-26 11:03:51.386621	system	system
5	DESIGNATION_READ	DESIGNATION READ	2026-09-26 11:03:51.388621	2026-09-26 11:03:51.388621	system	system
6	DESIGNATION_WRITE	DESIGNATION WRITE	2026-09-26 11:03:51.390622	2026-09-26 11:03:51.390622	system	system
7	RECRUITMENT_READ	RECRUITMENT READ	2026-09-26 11:03:51.393626	2026-09-26 11:03:51.393626	system	system
8	RECRUITMENT_WRITE	RECRUITMENT WRITE	2026-09-26 11:03:51.395623	2026-09-26 11:03:51.395623	system	system
9	ASSET_READ	ASSET READ	2026-09-26 11:03:51.397622	2026-09-26 11:03:51.397622	system	system
10	ASSET_WRITE	ASSET WRITE	2026-09-26 11:03:51.400136	2026-09-26 11:03:51.400136	system	system
11	ATTENDANCE_READ	ATTENDANCE READ	2026-09-26 11:03:51.402136	2026-09-26 11:03:51.402136	system	system
12	ATTENDANCE_WRITE	ATTENDANCE WRITE	2026-09-26 11:03:51.404132	2026-09-26 11:03:51.404132	system	system
13	ATTENDANCE_APPROVE	ATTENDANCE APPROVE	2026-09-26 11:03:51.406639	2026-09-26 11:03:51.406639	system	system
14	LEAVE_READ	LEAVE READ	2026-09-26 11:03:51.408646	2026-09-26 11:03:51.408646	system	system
15	LEAVE_WRITE	LEAVE WRITE	2026-09-26 11:03:51.410646	2026-09-26 11:03:51.410646	system	system
16	LEAVE_APPROVE	LEAVE APPROVE	2026-09-26 11:03:51.413649	2026-09-26 11:03:51.413649	system	system
17	PAYROLL_READ	PAYROLL READ	2026-09-26 11:03:51.415827	2026-09-26 11:03:51.415827	system	system
18	PAYROLL_PROCESS	PAYROLL PROCESS	2026-09-26 11:03:51.417825	2026-09-26 11:03:51.417825	system	system
19	CLAIM_READ	CLAIM READ	2026-09-26 11:03:51.419827	2026-09-26 11:03:51.419827	system	system
20	CLAIM_WRITE	CLAIM WRITE	2026-09-26 11:03:51.421841	2026-09-26 11:03:51.421841	system	system
21	CLAIM_APPROVE	CLAIM APPROVE	2026-09-26 11:03:51.42383	2026-09-26 11:03:51.42383	system	system
22	PERFORMANCE_READ	PERFORMANCE READ	2026-09-26 11:03:51.425832	2026-09-26 11:03:51.425832	system	system
23	PERFORMANCE_WRITE	PERFORMANCE WRITE	2026-09-26 11:03:51.427829	2026-09-26 11:03:51.427829	system	system
24	HELPDESK_READ	HELPDESK READ	2026-09-26 11:03:51.428829	2026-09-26 11:03:51.428829	system	system
25	HELPDESK_WRITE	HELPDESK WRITE	2026-09-26 11:03:51.43083	2026-09-26 11:03:51.43083	system	system
26	REPORT_READ	REPORT READ	2026-09-26 11:03:51.432829	2026-09-26 11:03:51.432829	system	system
27	USER_MANAGE	USER MANAGE	2026-09-26 11:03:51.434831	2026-09-26 11:03:51.434831	system	system
28	ROLE_MANAGE	ROLE MANAGE	2026-09-26 11:03:51.436829	2026-09-26 11:03:51.436829	system	system
29	AUDIT_READ	AUDIT READ	2026-09-26 11:03:51.438986	2026-09-26 11:03:51.438986	system	system
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.refresh_tokens (id, token, user_id, expires_at, revoked, created_at) FROM stdin;
1	9fea32f4-1f91-446c-8412-95ffbed7dd6744386c3e-3f5c-41f4-a4dc-c432e82bfd44	1	2026-10-03 11:24:58.540994	f	2026-09-26 11:24:58.540994
2	615a8dbf-69ef-4e21-9b7e-2a3902b524e1e9efda93-f6a0-44bc-b83b-0cdb450009c5	1	2026-10-03 11:25:07.530655	f	2026-09-26 11:25:07.530655
3	450a5d6f-5912-4978-8ee2-e6329831ed8f8493067f-044b-48e5-ac70-ed229b6e306e	1	2026-10-03 11:42:27.400147	f	2026-09-26 11:42:27.400147
4	efa1c7af-6daf-431d-b67b-200fa041b9959edc72b4-fa8e-4d78-b327-9982008f8039	1	2026-10-03 11:47:27.137098	f	2026-09-26 11:47:27.137098
6	b3cf8a82-cba4-4209-b3e1-1323353da8b06335913a-404b-4f88-a41b-164316ba2756	1	2026-10-03 11:52:11.249808	f	2026-09-26 11:52:11.249808
7	5ef84226-5e33-4f8c-8e42-36f3ac30ee83bc8fb1ab-12c7-4b8a-8737-d5c79bdfeff8	1	2026-10-03 11:52:35.495796	f	2026-09-26 11:52:35.495796
8	7ec6fbca-86d8-4b58-9e09-c5f33a409daab8ed9987-13b4-4432-87b2-1d727bfa37d8	1	2026-10-03 12:03:22.467547	f	2026-09-26 12:03:22.467547
5	e3e38c39-3f87-43cd-8187-57a982ac050b7ba1ec7c-feca-46a1-8f60-f87ee9caef01	1	2026-10-03 11:48:07.505888	t	2026-09-26 11:48:07.505888
9	70794174-1bd7-4fc1-a63d-6f0586dc13d0a8132bed-70f2-47ad-906f-87a25a45c76f	1	2026-10-03 12:06:13.256113	f	2026-09-26 12:06:13.256113
10	d90dcd99-865c-4e2e-904e-efd04fc0006b6c2bd6b5-f00b-449f-aad2-fece1f9afe16	1	2026-10-03 12:09:42.781402	f	2026-09-26 12:09:42.781402
11	80a1e01e-d812-4e2f-8050-8efb7b9cc9b1645b03cb-0aa4-4c73-97ec-1ca2db5ba0db	1	2026-11-27 09:37:02.285447	f	2026-11-20 09:37:02.285447
12	5b0b4f40-8f68-4e72-ba95-5cec2d12384ccb7b2ea0-1296-43a1-a9d3-ba1ca3aa6d1c	1	2026-11-27 09:40:35.155459	f	2026-11-20 09:40:35.155459
13	a8158b87-23b1-43e4-bb2a-e7dcda309990dbdf0d00-6770-4d88-968b-9309ec34164d	1	2026-11-27 09:40:51.2927	f	2026-11-20 09:40:51.2927
15	e72d1314-fde2-4fa8-a60c-a8773d239b6bcd9d9f56-29b5-4c92-a62c-e36a33819ebc	1	2026-11-27 10:07:10.365546	f	2026-11-20 10:07:10.365546
14	ebf45a7f-dfec-488e-8486-2f739c5c8a2dd9d22fe4-1142-4ab0-b6cb-64c117824502	1	2026-11-27 09:45:48.572873	t	2026-11-20 09:45:48.572873
16	82444f8e-312c-4f74-b0a5-92357fee0c4590508783-369f-490f-89b5-06e309804d99	1	2026-11-30 05:16:53.729387	t	2026-11-23 05:16:53.729387
17	cc01a30e-05c0-4684-bf5c-f7f3da699f2a6925d740-d7db-4528-a8a3-3e55e74896af	1	2026-11-30 05:33:14.669914	t	2026-11-23 05:33:14.669914
18	9d472066-ae6e-4dc5-8154-e6471c9af524cb6cb2b5-cbce-4198-bcdc-ce3f4019f525	1	2026-11-30 07:09:16.545617	t	2026-11-23 07:09:16.545617
19	86cc5900-7745-4d8e-aaf1-b75325cade05d53d05ef-8521-4c36-aaf9-53db83e7fe72	1	2026-11-30 09:15:53.692878	t	2026-11-23 09:15:53.692878
20	c23b1473-c0c0-4c47-a0ce-8020e01f32b6e249433c-9665-4729-8d77-470aa57b2a45	1	2026-11-30 09:34:18.223919	t	2026-11-23 09:34:18.223919
21	b67fa248-6623-4b7a-82c1-c0ba72ce34f72ffd47fb-7fb8-489e-a1c1-fb80475af7f3	1	2026-11-30 09:50:21.348075	t	2026-11-23 09:50:21.348075
22	e0a63e7e-d763-4d64-93c3-50eaa846842cfc4508c9-f450-4413-b5c6-e6f95eee2e37	1	2026-11-30 10:22:09.226949	t	2026-11-23 10:22:09.226949
23	3647f53e-34d3-46e6-9cf8-22802d7b1cc32b96e379-3118-42b3-9132-b5a11ff36bf5	1	2026-11-30 10:54:24.934967	t	2026-11-23 10:54:24.934967
24	ea3a8114-dd73-457c-9efb-0b775b8bc54a08a58a9a-fa29-42c5-b204-f88f55dd90e1	1	2026-11-30 11:09:45.157263	t	2026-11-23 11:09:45.157263
25	f753d10d-3fa8-45de-9b95-c68491e7e5699154adb0-878e-4186-be54-26517ad8122b	1	2026-11-30 11:24:49.035468	t	2026-11-23 11:24:49.035468
27	fde6fa16-9c26-4265-8fae-3e890a9614d6954e9bd9-d5ef-4b1c-8e7a-58f6b6eab3ca	1	2026-12-01 14:43:50.993496	f	2026-11-24 14:43:50.993496
26	3ffaa7cb-2c40-4d3a-8242-210e4bcd1f73502ff1a5-c320-433e-9fa8-bba1053d9ab4	1	2026-12-01 04:53:16.432051	t	2026-11-24 04:53:16.432051
28	7a7a1740-5483-4608-a10c-1fee0139ae810454f9f0-30dd-44c6-b808-61fc3131853d	1	2026-12-01 14:44:17.755638	t	2026-11-24 14:44:17.755638
30	28c26d34-a843-4647-a9f4-24bb10ba48e32528cc30-9b8a-461e-9204-35f74d8e713c	1	2026-12-01 15:04:10.016778	f	2026-11-24 15:04:10.016778
29	8e7da039-fd4d-4042-a34b-92e3694efedab519e5a2-a716-4fda-8460-78294b04ea22	1	2026-12-01 14:59:41.738913	t	2026-11-24 14:59:41.738913
33	a11e57c1-ce21-4043-8aef-cb9d9dc4dc0ea0c80525-9548-491f-908b-8c290fb4d27e	1	2026-12-01 15:18:40.046227	f	2026-11-24 15:18:40.046227
34	cdc11769-88b2-4b75-96a6-122b638fd096df38862a-e0f9-4f42-ac70-5b02eb2cbc92	1	2026-12-01 15:19:19.669633	f	2026-11-24 15:19:19.669633
31	510fbaa2-d04a-463e-88c7-5aa00eea5792cc786f0d-6049-4ab9-b1a1-0fe5eb8e0796	1	2026-12-01 15:04:41.993876	t	2026-11-24 15:04:41.993876
32	9a131ca0-4388-4255-9b55-f4680430a4971349a20f-2b6c-40da-9411-b2c7dc55de64	1	2026-12-01 15:16:13.830197	t	2026-11-24 15:16:13.830197
35	9cd5ee10-e207-4b27-a278-20debd0c338c5f8c1a56-e2be-47c7-925d-ca61b6d6d1ac	1	2026-12-01 15:24:45.806172	t	2026-11-24 15:24:45.806172
36	072e517e-b3f6-4d8b-be5c-6db6f51e0ead9c8ce257-7c92-4629-b382-e9ff6ec3ab09	1	2026-12-01 15:39:24.598162	t	2026-11-24 15:39:24.598162
37	aecac38f-b13d-413a-85d8-b7815aa3112bb5ace8ce-9060-454e-9f7e-3bbcbc1abc08	1	2026-12-01 15:44:02.919328	t	2026-11-24 15:44:02.919328
40	b243d409-fa75-47e7-beb7-1f780c44dceb9a38336d-52bc-4c5e-9cac-1e47abaa2ce6	1	2026-12-01 16:15:28.260575	f	2026-11-24 16:15:28.260575
38	96c43512-d024-4724-aacf-55932164c285344b8e81-deac-4a0c-b9ef-4dbdb8234580	1	2026-12-01 16:04:22.875194	t	2026-11-24 16:04:22.875194
42	93a9f70e-84aa-4189-985f-05ca6e6bdb603489e135-faa4-49a4-a7fd-32002eed017d	1	2026-12-01 16:31:13.442172	f	2026-11-24 16:31:13.442172
41	51ce8a8e-1a5b-4405-8c4a-af8c57fb1a8ae347e1ad-7c3a-444a-849e-898cb98a6a78	1	2026-12-01 16:20:15.644666	t	2026-11-24 16:20:15.644666
39	9bf89fb5-9173-4175-8f13-514b905264529a642ccd-bf35-4787-875f-69cc91c7fdb7	1	2026-12-01 16:15:14.048261	t	2026-11-24 16:15:14.048261
45	25dbf310-5f1d-4e64-b85d-d6285107b962b2d692a3-dc8a-44df-8fbc-b8a211bd789f	1	2026-12-01 16:42:30.632023	f	2026-11-24 16:42:30.632023
46	2be59e1a-8b3b-4dc5-a1e7-45d7459df084c2e25a27-a2df-448a-8248-2caf0e0aaf50	1	2026-12-01 17:06:15.283221	f	2026-11-24 17:06:15.283221
44	8d0d76bf-30d1-4d40-90ea-b7a339c26f32ea0b9dbd-379f-430d-b686-c37aedff034f	1	2026-12-01 16:40:19.278108	t	2026-11-24 16:40:19.278108
47	f24a6a78-a865-4fa3-8da4-44a97388932c60a724a7-e2a9-4503-bd8e-d1238c17a65a	1	2026-12-01 17:08:15.645315	f	2026-11-24 17:08:15.645315
43	c5287069-f91c-4b95-8a99-0a15c444fc06c000a232-bd02-440c-9633-c29f83f0120b	1	2026-12-01 16:38:07.944153	t	2026-11-24 16:38:07.944153
49	968e11a9-e80f-4ba9-b762-314b12ce843539d7676e-8251-46b3-a4cb-5fc0fb9e067b	1	2026-12-01 17:10:16.716489	f	2026-11-24 17:10:16.716489
50	828b2ce1-a8fd-4460-8d0f-e1bbda0d148fbf96b710-95b7-4b43-9ad2-e7a68004307a	2	2026-12-01 17:15:55.095902	t	2026-11-24 17:15:55.095902
51	f6a00029-d138-4f8f-8ede-950d5831182f9c03c141-56c6-4677-b296-af44c9039737	3	2026-12-01 17:21:23.086234	t	2026-11-24 17:21:23.086234
48	f871786c-dc40-4c17-91e3-0cf490886e05ebc575e5-d3ac-4f10-88cd-0a06f7f79049	1	2026-12-01 17:08:48.438515	t	2026-11-24 17:08:48.438515
53	69dfcd3b-1de2-4b1c-8f39-56eac385cc9209c62cc5-6f1f-4b71-ba0f-2ddcef06296b	1	2026-12-01 17:25:30.851461	t	2026-11-24 17:25:30.851461
54	c9f4d4a9-dab9-4a28-8124-6ead888831fe0cb05c6e-52ee-46c8-98de-58f42de35512	3	2026-12-01 17:43:57.944443	t	2026-11-24 17:43:57.944443
52	881ba4c5-a922-4336-87ed-4d6a2d0940cfbd2d12cf-708e-41d9-8c4d-5ccbbe2517f7	3	2026-12-01 17:22:17.882965	t	2026-11-24 17:22:17.882965
57	e76196cf-2923-493a-9781-56aef4331e96a986b21c-6041-4582-ac1b-756fad085442	1	2026-12-01 17:49:06.534469	f	2026-11-24 17:49:06.534469
59	994ed0d8-ca23-47c9-9d94-668ff14a622a875f1452-235e-4f9d-a6b7-2e558715d83f	1	2026-12-01 18:16:47.771748	f	2026-11-24 18:16:47.771748
58	5f4ad957-ac2b-4fe8-ad02-c4ded218f9d529972094-339c-4de0-a277-771f65ef5c73	1	2026-12-01 17:49:19.823159	t	2026-11-24 17:49:19.823159
60	bc1973af-2a55-4e6e-bc98-b82d9f73881225c0b907-31ec-4833-8166-d241d88f7bd2	1	2026-12-01 18:16:50.099281	f	2026-11-24 18:16:50.099281
56	1e798a74-b688-4667-96bc-4ff6094f0dcf218b8f8c-a126-48e3-bc25-142001ea31a9	1	2026-12-01 17:46:43.909298	t	2026-11-24 17:46:43.909298
55	9e697132-71ac-4990-945d-70938cf6550f9935cb67-189e-4771-ae2d-b523723e3bae	1	2026-12-01 17:46:42.905244	t	2026-11-24 17:46:42.905244
62	d0ad4705-59c2-4769-8bf5-e412758549b9f8f1a528-683c-4bae-9ef0-238dce8248ff	1	2026-12-01 18:21:32.043613	f	2026-11-24 18:21:32.043613
63	d8659936-b528-4d8d-9d0e-3e33ad7d70f4db63792e-2537-40ec-b051-4901e45ddd42	1	2026-12-01 18:24:37.640667	f	2026-11-24 18:24:37.640667
61	e7ccf2b3-c169-448e-9edd-be79204d105e124e4500-1098-4ab8-ab15-8c4c34830a9f	1	2026-12-01 18:16:50.172843	t	2026-11-24 18:16:50.172843
65	d9e10b59-a462-4918-9d74-df2e9591aba8f8427ab4-390e-450c-801e-55d5756fa222	1	2026-12-02 06:37:27.08255	t	2026-11-25 06:37:27.08255
66	6a19afb7-4180-49e2-ba1b-00cd0ab562f6237173fb-da5f-4527-a240-c3db3998f443	1	2026-12-02 06:37:27.228145	t	2026-11-25 06:37:27.228145
68	12e78003-f41f-4a2d-95ad-61d5cc773f6b9609e798-0fea-4cc5-b744-61615b7809b6	1	2026-12-02 06:52:35.956861	f	2026-11-25 06:52:35.956861
64	e3ddabbe-ba1a-49b4-97a2-f68d7bab21d7a075ff0a-2ae3-407a-945b-81eafb540018	1	2026-12-02 06:37:26.993959	t	2026-11-25 06:37:26.993959
69	81fb533e-5123-4c43-bc37-9b9587171ac548ece290-9815-4980-944d-7623c95746d9	1	2026-12-02 06:58:44.084166	f	2026-11-25 06:58:44.084166
70	ec74781c-1a3e-4dab-8a57-9ca24f2c41760dfd2924-b0f6-4509-92f1-ff48c31bc942	1	2026-12-02 07:01:11.796296	f	2026-11-25 07:01:11.796296
71	bd91abd1-5724-4b30-8014-c40dee4649cc37ee0d7b-2b77-4be8-906f-eb1fc2331e82	1	2026-12-02 07:07:53.350368	f	2026-11-25 07:07:53.350368
72	c8fb7bba-5e51-4ae7-8517-ee428a066bc7b112080d-22ec-4cb2-9175-c34cf2d0532f	2	2026-12-02 07:08:17.936736	t	2026-11-25 07:08:17.936736
74	c6f97dd9-cc83-4010-be29-c3aec6808ee573f5083d-1ea9-4dc5-a350-c56d5e7ac042	1	2026-12-02 07:12:15.829838	f	2026-11-25 07:12:15.829838
67	cee105bc-4ab8-40c4-a01e-1a1d4022ea6551a9028a-ce5c-4e47-871d-17bc3c8b8d0f	1	2026-12-02 06:37:27.329768	t	2026-11-25 06:37:27.329768
76	58038077-f988-43ca-99b3-390875226b66e74b6753-d97a-4b3b-bd8c-e1fde609ff45	3	2026-12-02 07:15:45.576541	t	2026-11-25 07:15:45.576541
77	b1c395a3-d8f8-4ef6-86a2-afe634442dc808eda71f-5ea9-4822-aa58-5d801d374770	3	2026-12-02 07:16:46.073229	f	2026-11-25 07:16:46.073229
78	e42aea57-995c-4241-893c-831bfdcbe78fe22d36fd-3192-4872-b82e-2fade3d5ff2c	1	2026-12-02 07:18:28.578594	f	2026-11-25 07:18:28.578594
79	a09e416d-0e64-4eeb-b75e-2f41a523c9b96c710408-416b-4543-84d7-9bb363a0a7ef	4	2026-12-02 07:20:58.348328	t	2026-11-25 07:20:58.348328
80	9eff8bff-62af-4e74-b5ed-3bb57c27630a6ba829f5-3df4-40da-a1fa-02339d02ae6b	4	2026-12-02 07:21:31.57368	f	2026-11-25 07:21:31.57368
81	e59b6392-5176-470e-8523-3eee9971b263db39a3e3-6dbe-4ff8-94e5-1eecf561852b	1	2026-12-02 07:26:54.24094	t	2026-11-25 07:26:54.24094
82	f21b38ba-e45e-497a-b028-4b4eccbefb76890f8956-ccff-48e5-92f5-4b8e424ce6df	1	2026-12-02 07:43:59.134219	t	2026-11-25 07:43:59.134219
84	05d9e004-2b9f-4902-93d9-a42283e4b5f4b7ff4975-4ee5-4f0d-845e-50f3d0be6aa2	1	2026-12-02 08:25:34.621041	f	2026-11-25 08:25:34.621041
83	875a7d58-2483-47ca-a938-cfd8646da42f1d937343-7a62-4821-bc0f-44ba3c79a7a9	1	2026-12-02 08:09:24.818131	t	2026-11-25 08:09:24.818131
86	6a0bc92c-37bb-489d-8faa-65b03e82515c0c4c20ca-563a-4d3c-bea4-5a56b20ae4f9	1	2026-12-02 09:56:10.918951	f	2026-11-25 09:56:10.918951
85	c3c18385-faaf-4954-babe-79d091fe5c177593a4f5-af85-44a0-a4f2-a951f57e377a	1	2026-12-02 08:26:11.6814	t	2026-11-25 08:26:11.6814
88	8baaf487-e7e5-4afd-b9fd-da0b80586614e2df81aa-320f-43b1-a631-f62d7645c2d5	1	2026-12-02 10:33:36.770534	f	2026-11-25 10:33:36.770534
89	50e4e554-28d4-442b-bfa4-84868ad7cde729d99b1f-9beb-41ab-ab75-9d01fd6b45a8	1	2026-12-02 10:34:15.472327	f	2026-11-25 10:34:15.472327
90	e060b8b7-9afc-487d-90e5-ff9d1443fd3dc4ef2d41-bd65-44b0-8f79-8d358f59468d	1	2026-12-02 10:45:57.933703	f	2026-11-25 10:45:57.933703
87	eaedef53-0f02-42a2-8eee-1ed38c6f295f65ab8852-6b12-4159-832b-2a1bdf97a03a	1	2026-12-02 10:31:30.912549	t	2026-11-25 10:31:30.912549
92	fe3751c9-37b1-4755-b911-d6e325e75145b6b64c48-8d08-418f-901a-8cb831d02b3c	1	2026-12-02 10:51:38.90959	t	2026-11-25 10:51:38.90959
93	48f9bea1-ebe1-444d-ba3e-7059b338c4f9dd48ec89-9cc8-4032-bb9d-2ac8697f01c9	1	2026-12-02 11:13:48.071427	t	2026-11-25 11:13:48.071427
95	b908a407-db00-4cbd-9205-757603c1ba00e659d951-484a-40de-ae69-ffa7f355ddc6	1	2026-12-02 15:30:52.709576	f	2026-11-25 15:30:52.709576
97	8c96ee2c-1250-474a-a5a5-430e91160fff145f3603-c957-45d2-b206-e936cea110a5	1	2026-12-02 15:31:09.122266	f	2026-11-25 15:31:09.122266
99	b270823e-9d21-4700-a7a0-2e4b307df08f70ebd654-e22b-493c-bce6-f831ebe4c73f	1	2026-12-02 15:31:19.192143	f	2026-11-25 15:31:19.192143
101	f7cd8ef6-35b8-47a8-aa1f-098b86ab74d678723bbc-961e-44b8-8729-89c6ead6bc8e	1	2026-12-02 15:33:16.760993	f	2026-11-25 15:33:16.760993
94	d039cf07-e6eb-49e4-b0ff-33f4eab47f01d81e7999-2c99-4aaa-9b80-97c6e0f612e5	1	2026-12-02 15:16:12.946929	t	2026-11-25 15:16:12.946929
102	cfd63e5a-3cbe-4aea-92c4-b2989e54897652de993e-13cb-49a9-a157-c30d5d6836d9	1	2026-12-02 15:33:36.964704	t	2026-11-25 15:33:36.964704
103	90980053-ace5-4598-b5bd-88deb06927f1af94b4f5-4761-4648-8bbe-ffc10d6ce573	1	2026-12-02 15:56:57.857142	t	2026-11-25 15:56:57.857142
105	fd7b0471-0ab9-4a6b-8313-546673b5daaba33c43f8-208d-4814-8e23-2806409cb856	1	2026-12-02 16:26:58.015042	f	2026-11-25 16:26:58.015042
104	a5aeada8-ecb8-41c0-8df3-b605a4694105e41c8507-a77a-4d63-83ab-a84297a490e0	1	2026-12-02 16:25:07.606982	t	2026-11-25 16:25:07.606982
73	d1274ad8-9dcd-4ecf-b4c9-2fc53cfefc4c2c43767c-ff12-4a4c-a2d8-1661bdddc78c	2	2026-12-02 07:09:04.045066	t	2026-11-25 07:09:04.045066
107	38585084-42d3-4d25-afff-ff7c6a11de512a206daa-e909-4d46-91b1-f76b9f77cbd4	1	2026-12-02 16:29:53.067614	f	2026-11-25 16:29:53.067614
108	fc57d18e-558e-4c44-b342-2d8703ecc137fe0ffbfb-c3ca-4ae2-8a1d-ce0463362461	1	2026-12-02 16:32:44.763001	f	2026-11-25 16:32:44.763001
109	6172cb8d-8e59-4cb5-9db7-a78e4a99af314a367c6b-723b-4ecf-b728-2ee6355043a2	1	2026-12-02 16:33:15.588601	f	2026-11-25 16:33:15.588601
110	1bc8fce2-77e2-4e00-b8da-31fec53f588baa04fd33-276b-402b-b484-e6e2e76fd05e	1	2026-12-02 16:33:28.645023	f	2026-11-25 16:33:28.645023
111	42ef753c-c7af-4b5e-8eff-4ff66dd6d6e75d1bdee0-7682-428d-85d2-8e02fbeb6f47	1	2026-12-02 16:40:28.607065	t	2026-11-25 16:40:28.607065
114	2c496223-03e4-4624-8281-7fc736453b8e49118fa2-4798-417f-9c57-8a7349a30ad1	1	2026-12-02 16:57:36.640233	f	2026-11-25 16:57:36.640233
112	42b2b16f-1252-4996-b9d7-6cde5f2bb2790c67ede7-52c7-464a-a2a8-01932b102229	1	2026-12-02 16:55:33.378223	t	2026-11-25 16:55:33.378223
116	0a69c723-59db-4df7-8ace-668605a27c124d3797cb-73d6-44bf-a6a3-201353437d4c	1	2026-12-02 17:15:28.702191	f	2026-11-25 17:15:28.702191
115	3f8fd783-c468-4beb-a03d-137e4d79ccfaa161ec99-0e7f-405a-8594-83003c162e4d	1	2026-12-02 17:13:09.660916	t	2026-11-25 17:13:09.660916
117	e11ddfee-5e92-428a-a686-01195bf9d45c4c267883-62d6-4548-b93f-961538b553ee	1	2026-12-03 05:09:20.243616	t	2026-11-26 05:09:20.243616
118	e4df4d7f-a295-4e5a-abb2-309e09141c2961caeafc-6ddf-4783-a5d7-39a49492a61f	1	2026-12-03 05:24:26.235891	t	2026-11-26 05:24:26.235891
120	400fbc9a-3b08-4628-93fc-c0b9c0062e31affaa8bb-89f2-4da5-8791-3c63b13f7bed	1	2026-12-03 06:43:52.589962	f	2026-11-26 06:43:52.589962
119	7f1c76d4-fae5-4e8d-80c0-43dee912e9ea427bab51-9185-4867-b39e-ea21a5d12469	1	2026-12-03 06:27:55.695781	t	2026-11-26 06:27:55.695781
123	d59552b3-97d1-4bf5-bf76-866ed21e36490a745e76-d32e-4d90-8baf-0430fe7927df	1	2026-12-03 10:06:10.074689	f	2026-11-26 10:06:10.074689
122	4e309528-205d-49fc-8ae9-fb76c3bbd224a21b1953-3cdf-4622-8c4d-73a7d21f8083	1	2026-12-03 06:44:39.164958	t	2026-11-26 06:44:39.164958
124	f0e686c0-878e-4356-ad4c-498c4901d3efbc3e86a3-fedc-4b4e-be5b-1cd9cae41170	1	2026-12-08 06:28:15.262488	t	2026-12-01 06:28:15.262488
125	475673fc-54ed-4267-9d63-54b8f894eadd54034b34-6347-494f-804e-4b2f831fa16a	1	2026-12-08 09:31:21.09858	t	2026-12-01 09:31:21.09858
126	dc78a898-1e61-4e98-af1a-6bd6db0bc8adfd55ec59-8e8e-4786-bfcf-11906907b391	1	2026-12-08 09:50:11.778774	t	2026-12-01 09:50:11.778774
127	ec89a72b-412e-4ebb-aac1-767697be89cbeaaf428c-7a0f-4f51-8997-90334f0549c2	1	2026-12-08 10:17:46.313734	t	2026-12-01 10:17:46.313734
128	d0f7d155-4061-43e5-89ca-611cc537db29c6cbce9e-d7fa-457b-b6cc-2e41ed9ae8f2	1	2026-12-08 10:35:51.348776	t	2026-12-01 10:35:51.348776
129	7d4aec4c-e7b2-42a9-abe2-85be6027d4a779da8add-b364-4690-9daa-38c0c2864176	1	2026-12-08 11:07:21.265262	t	2026-12-01 11:07:21.265262
130	59e8a916-4d74-4c0f-9b0c-26b39c7b36355446a3d5-2ba5-4614-9d65-8a8780fcc527	1	2026-12-08 11:07:21.467275	t	2026-12-01 11:07:21.467275
131	7efe672a-ef1d-44d0-bcd1-9e164eee381df3e330ff-25e6-4e50-aca0-d6124b59a2b3	1	2026-12-09 09:55:12.362739	t	2026-12-02 09:55:12.362739
132	92645c19-2f7c-4ff7-930c-44f4c73ffbba13efed09-5261-4167-9f38-87ba332b8939	1	2026-12-09 11:31:44.686054	t	2026-12-02 11:31:44.686054
133	999ba114-fef1-4728-96aa-6b2ca3f905d1a6a8481c-7adc-42e1-9f26-10f2f78b8653	1	2026-12-12 10:55:28.661085	t	2026-12-05 10:55:28.661085
134	37bc3370-0cbf-416b-9d72-677111bc1b75bc3d1f9d-0440-41a9-b880-53c41246e63a	1	2026-12-12 11:12:00.423894	t	2026-12-05 11:12:00.423894
75	80f7de38-bb45-49f1-97aa-5332a75d876b6589e9dc-5c26-4c92-a04a-aa50d60f9768	2	2026-12-02 07:13:12.069697	t	2026-11-25 07:13:12.069697
91	3321e9ad-8afc-4a85-aed5-1f62ed3e839d314e9c74-3909-4184-8242-732cedd1d7ca	2	2026-12-02 10:45:58.936541	t	2026-11-25 10:45:58.936541
96	974890a3-4125-4b7b-b547-f77bec56641be2b8022c-ece2-4954-8555-291fd9bfba45	2	2026-12-02 15:30:52.930328	t	2026-11-25 15:30:52.930328
98	29f4750c-15fd-4881-95e2-8c35c81a929cc252b70b-2e37-4a5a-8ba6-ed5fcc452d2d	2	2026-12-02 15:31:09.242728	t	2026-11-25 15:31:09.242728
100	e728dd65-64fc-48de-a1ea-ffd5c0ee432b18d61ea7-b003-478d-a1fd-ef9f25a91c2a	2	2026-12-02 15:31:19.294234	t	2026-11-25 15:31:19.294234
106	3d172907-85c5-4f24-8aad-2bb3c5c3ee07db0c0e16-fba4-4903-b653-b73d259c09c6	2	2026-12-02 16:26:58.195679	t	2026-11-25 16:26:58.195679
113	6ceaed15-f2dd-492d-9050-648c89f1345f17421871-66ab-44b3-ab9f-ad0f635bcce7	2	2026-12-02 16:57:36.459131	t	2026-11-25 16:57:36.459131
121	ac9bd0e7-999f-4184-9932-18bb65de44adf7779278-d1d4-4690-98ee-bedcc318834d	2	2026-12-03 06:43:52.890297	t	2026-11-26 06:43:52.890297
136	1c522879-147f-4e40-84b4-a75eb5eb18f1bee0c12f-4e9a-46ca-af00-bfa785e8c767	1	2026-12-12 11:45:42.885296	f	2026-12-05 11:45:42.885296
135	99c6b997-a6e6-4323-acfc-832fa00a1294088f1566-9cc9-4681-9767-c38d6150216b	1	2026-12-12 11:29:48.59913	t	2026-12-05 11:29:48.59913
137	8cf1e3c0-3771-46cf-b8f2-b9871cbf34794256a07c-285b-4f34-9e4a-a0cf183109a8	1	2026-12-14 13:10:32.335167	f	2026-12-07 13:10:32.335167
139	19229d47-bf36-4221-b704-cf5d7cb6d584f625815c-6671-4b70-8986-9ca4e7b3c7c3	1	2026-12-14 13:23:55.81903	f	2026-12-07 13:23:55.81903
138	d3817628-ede2-4938-a425-c9bbfe3e554c80bb4c88-1aa6-464e-a08d-ed12c8e2281c	1	2026-12-14 13:16:21.388722	t	2026-12-07 13:16:21.388722
141	511feb4b-3806-4b59-b7b6-5ae83c2189698cfc6b95-fb73-473a-8ca0-17bf14cc887b	1	2026-12-14 13:34:45.79774	f	2026-12-07 13:34:45.79774
140	efc12769-f321-48dd-b207-a4dfd733dbbc5972b17a-fa7e-4c1b-abf8-6c85a5519be7	1	2026-12-14 13:33:57.876375	t	2026-12-07 13:33:57.876375
144	f81e786e-9ffb-427b-bf22-7d2c28fd2d6c026b9df5-4b9d-4bab-807f-9b77529ea0a4	1	2026-12-14 13:52:03.426488	f	2026-12-07 13:52:03.426488
142	1b801749-9a87-4fe3-b53c-29f8fc8fb32e236d51a8-c68e-4f2f-a751-a607a9274712	1	2026-12-14 13:35:11.075121	t	2026-12-07 13:35:11.075121
143	bdb7386d-9fc3-4ec8-bd7f-035de88ffa2eb8fb2e33-ddd1-49e2-82b1-60298b81b44e	1	2026-12-14 13:48:58.155775	t	2026-12-07 13:48:58.155775
146	e81d1bf4-4b5f-48b9-a1bd-ecb3aa8b14c83a947ba4-8ef0-4ffb-a42e-dcfd35e28ff5	1	2026-12-14 14:06:51.003679	f	2026-12-07 14:06:51.003679
145	dbb889ad-ef88-4286-819d-44d8980d12ff644f4b8c-c3c5-424b-bd45-83afe534ce33	1	2026-12-14 14:05:19.566564	t	2026-12-07 14:05:19.566564
148	471350b2-e6b3-4f7d-80cf-dedb46274ff0f4bcd24e-93ea-4be9-984d-513e14c616f3	1	2026-12-15 04:29:28.941943	t	2026-12-08 04:29:28.941943
150	c7108ad2-5892-4fca-bd2b-0c8ebc8787665e827626-40f0-4aeb-b61a-1763f497bd09	1	2026-12-15 04:48:09.175878	f	2026-12-08 04:48:09.175878
147	18c6a730-19bf-4d13-83c1-aeb007b553f983cbe235-9ed2-4dbb-b122-bc25acf04abf	1	2026-12-14 14:07:16.7324	t	2026-12-07 14:07:16.7324
151	4e3717e6-0050-485c-bb40-2e845004214846997f13-4fee-4ed5-8899-c4f1ed5de1f4	1	2026-12-15 05:02:56.002014	f	2026-12-08 05:02:56.002014
152	e7574b3d-4cbb-4db7-99fd-61904582e65f46928b47-8355-49e5-8890-5274828f5af2	1	2026-12-15 05:03:15.151219	f	2026-12-08 05:03:15.151219
153	af4dab44-08d0-4b1b-b678-33fdda1fd4e8828b0526-34fc-43e1-b7c6-d3949503ef63	1	2026-12-15 05:03:54.505562	f	2026-12-08 05:03:54.505562
154	898915f3-68cc-4502-8af4-7e945067fe9ce9b6d084-0b8f-4393-80b4-6612b1b3c2a6	1	2026-12-15 05:04:47.985878	t	2026-12-08 05:04:47.985878
149	3d393488-8b39-4545-85c5-c0b52ee4f83f996f1b1c-41b8-446e-9783-206964eb225e	1	2026-12-15 04:48:08.936473	t	2026-12-08 04:48:08.936473
155	163c46ca-c0b1-44f6-b936-235c1bc85f1ad8a9907e-1062-468a-8ca2-ad9a913d5cfa	1	2026-12-15 05:08:46.188343	t	2026-12-08 05:08:46.188343
156	e106c44b-9c7d-4019-889b-82bb56b834bfbdcbcf84-319b-4187-9de3-1192d2ac418f	1	2026-12-15 05:19:59.154409	t	2026-12-08 05:19:59.154409
159	d9ef3f52-2541-422b-91b1-3c4bdc9bbeeebc6b3ab3-a57d-416d-b34e-6048a98cd654	1	2026-12-15 05:39:32.529006	f	2026-12-08 05:39:32.529006
157	e2354854-4d40-4c5b-b9ee-59931399bb527092f7ba-3aa8-48a4-8d7b-66b8ec1ed8e9	1	2026-12-15 05:26:03.766965	t	2026-12-08 05:26:03.766965
161	edbe9f38-8380-45be-9256-c95a73be6293d7a4100e-a757-4397-9789-69bfcb68ac20	1	2026-12-15 05:49:55.116652	f	2026-12-08 05:49:55.116652
158	53febf09-1a64-4277-9764-0d053ed1d42ba2d9a51a-58f8-4cc6-b9e3-8cef0ca0b2cf	1	2026-12-15 05:36:27.755949	t	2026-12-08 05:36:27.755949
163	0aac9740-f9ce-4341-bda9-8698eed8257e1f7536bf-07e8-4c1a-b9f3-840fadcc4509	1	2026-12-15 05:54:58.186985	f	2026-12-08 05:54:58.186985
164	4fe51f45-9c7a-4cb2-9dae-9abcd4ab8d7c6b042af4-aeeb-4cbb-9469-b3b74dc4160d	1	2026-12-15 06:03:08.536837	f	2026-12-08 06:03:08.536837
160	36a73158-43ce-442c-af9b-baff3e318a917fb2002b-e292-4985-a24e-a40cdad8d42c	1	2026-12-15 05:47:59.774922	t	2026-12-08 05:47:59.774922
162	3aabba9c-fc31-4c6b-b194-d5e530ea4e16fcd11551-6468-44c3-8a88-5c2174dee5b6	1	2026-12-15 05:52:47.299438	t	2026-12-08 05:52:47.299438
165	05869461-0a54-47f9-b586-f919b8dda440531207b7-0741-41ce-a83d-cae69c20c015	1	2026-12-15 06:09:28.756886	t	2026-12-08 06:09:28.756886
168	a4757f0b-1d95-459f-b6d8-25b65548c02b8d2428af-811c-49d8-9d35-82c45444d363	1	2026-12-15 06:28:30.963382	f	2026-12-08 06:28:30.963382
166	283b6942-a9d6-4618-8a8a-bb20f4ba2f8ce2b46f1d-274f-4c1f-9c8c-3abed4b7fad4	1	2026-12-15 06:11:00.83751	t	2026-12-08 06:11:00.83751
169	ac3add8d-7e75-446b-b9f6-9863631058d2be9aef86-2617-4c06-b4d1-fe2d75d005d3	1	2026-12-15 06:31:10.142442	f	2026-12-08 06:31:10.142442
170	b73ee80e-362b-48b7-bcd1-dcec0386cf41a0ca16a9-8b7b-4864-9278-e60782e13a13	1	2026-12-15 06:31:29.543203	f	2026-12-08 06:31:29.543203
167	3a8ccd29-d2ca-474c-94f1-66041a44017a238c5f92-5eb6-4eb7-b9dd-48934f2c70d8	1	2026-12-15 06:28:04.410263	t	2026-12-08 06:28:04.410263
172	1b728d16-1920-46d9-9d5f-0694fc46996e2a76c77c-1f6b-43b9-bf4d-5ca4959b886b	1	2026-12-15 06:45:52.257503	f	2026-12-08 06:45:52.257503
174	f15b65b9-5baa-46bd-87bb-8d4fce27c6854a820ae2-3865-4f96-88ec-7cd1d73c3e0a	1	2026-12-15 06:51:41.080205	f	2026-12-08 06:51:41.080205
175	39f65dec-a02e-478a-97a4-d0006b08d9fbd15216c4-93b1-4514-a4f4-720f9ee4ace9	1	2026-12-15 06:57:54.041426	f	2026-12-08 06:57:54.041426
176	00e4e7d9-89dd-4716-99df-41fcffeb3093692e09f5-94dd-4d4e-96b8-705f54023ac4	1	2026-12-15 06:59:38.822225	f	2026-12-08 06:59:38.822225
177	643681a0-c4eb-4905-a651-fd7dd94295365437995c-47a6-4eed-b411-76e03b96507d	1	2026-12-15 07:00:42.768042	f	2026-12-08 07:00:42.768042
171	01bffe5e-562f-4893-8a1c-6d66a9822cbeb218bee0-8d53-4eb1-b25d-6101154006bd	1	2026-12-15 06:45:11.497567	t	2026-12-08 06:45:11.497567
173	90a0eb41-5156-4a74-abf9-c690c525603b799dd612-1eda-4fcf-b37a-bc2e44eed465	1	2026-12-15 06:50:28.239979	t	2026-12-08 06:50:28.239979
178	90b6e6fe-db1b-4ade-aa75-94ba57d6eb9d3b7fd7e9-3ede-4aca-ba9d-d8c6457d76cb	1	2026-12-15 07:02:45.456297	t	2026-12-08 07:02:45.456297
180	f46c4a04-f6dd-438d-bc83-8f530fe16bd6d20174d1-fcdf-47f1-a7a4-1a2edcdf8b70	1	2026-12-15 07:19:29.804563	t	2026-12-08 07:19:29.804563
182	86d32eaf-eeeb-44ea-899d-32db02adc4daa61b9fde-f06b-438d-a902-6ec9d3cb0b54	1	2026-12-15 08:43:55.641119	f	2026-12-08 08:43:55.641119
183	d97f029f-33e4-47cb-9e03-7d6d9a2491ef673e686c-67fd-4806-b441-13f599bbe072	1	2026-12-15 08:49:25.715653	f	2026-12-08 08:49:25.715653
179	988a8108-ac68-4fda-afdf-2d20324b35b27a599a89-ce25-4d82-9791-379571d2d40c	1	2026-12-15 07:14:22.988065	t	2026-12-08 07:14:22.988065
181	d5230813-1f1f-463f-8a38-9bc196b25767803d935e-d054-434b-ba99-bb998257f1fd	1	2026-12-15 08:40:06.850019	t	2026-12-08 08:40:06.850019
186	39de5647-ccc8-4912-82a4-c1e0803e128802a8165e-f427-42a5-8395-00ceca62237b	1	2026-12-15 09:10:12.910001	f	2026-12-08 09:10:12.910001
184	aebb84d8-2acf-4e2c-8c44-25ea36f76c1e8292eda2-0e43-404f-8b83-00e592fee2b2	1	2026-12-15 08:50:11.221045	t	2026-12-08 08:50:11.221045
187	a57481b5-71b0-4811-b4ee-a8e2c78a2537b6e65f10-0959-4c55-93eb-90d2e4a4f754	1	2026-12-15 09:11:17.443857	f	2026-12-08 09:11:17.443857
185	2e25834e-f37f-4d6a-ad97-6810b500ac8180f33478-29c7-4184-84d4-3d7ea404a6e3	1	2026-12-15 08:55:47.47256	t	2026-12-08 08:55:47.47256
188	3c61560b-3ed7-4dbe-81c0-8a1d4a556357a77811c7-be80-46aa-8199-d2d106ad208f	1	2026-12-15 09:13:33.120499	f	2026-12-08 09:13:33.120499
\.


--
-- Data for Name: role_permissions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.role_permissions (role_id, permission_id) FROM stdin;
1	9
1	19
1	5
1	10
1	28
1	25
1	6
1	3
1	4
1	15
1	14
1	23
1	8
1	1
1	2
1	13
1	21
1	12
1	29
1	24
1	20
1	18
1	22
1	17
1	16
1	7
1	26
1	11
1	27
2	9
2	5
2	10
2	12
2	6
2	24
2	25
2	3
2	22
2	4
2	14
2	15
2	23
2	16
2	7
2	8
2	1
2	2
2	26
2	11
2	13
3	22
3	14
3	19
3	23
3	21
3	16
3	1
3	26
3	11
3	13
4	22
4	14
4	1
4	11
5	22
5	14
5	15
5	19
5	17
5	12
5	1
5	25
5	20
5	11
6	18
6	19
6	17
6	21
6	26
7	1
7	24
7	25
\.


--
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.roles (id, name, description, created_at, updated_at, created_by, updated_by) FROM stdin;
1	SUPER_ADMIN	Full system access	2026-09-26 11:03:51.444983	2026-09-26 11:03:51.444983	system	system
2	HR_ADMIN	HR operations	2026-09-26 11:03:51.457996	2026-09-26 11:03:51.457996	system	system
3	MANAGER	Team management & approvals	2026-09-26 11:03:51.45999	2026-09-26 11:03:51.45999	system	system
4	TEAM_LEAD	Task assignment & tracking	2026-09-26 11:03:51.462993	2026-09-26 11:03:51.462993	system	system
5	EMPLOYEE	Self-service access	2026-09-26 11:03:51.46499	2026-09-26 11:03:51.46499	system	system
6	FINANCE_USER	Payroll & finance	2026-09-26 11:03:51.466991	2026-09-26 11:03:51.466991	system	system
7	HELPDESK_USER	Support desk	2026-09-26 11:03:51.469501	2026-09-26 11:03:51.469501	system	system
\.


--
-- Data for Name: salary_structures; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.salary_structures (id, created_at, created_by, updated_at, updated_by, active, basic, effective_from, employee_id, hra, other_allowances) FROM stdin;
1	2026-12-08 06:58:19.585851+00	admin@hrms.local	2026-12-08 06:58:19.585851+00	admin@hrms.local	t	9017.00	2026-08-01	9	2254.00	3757.00
2	2026-12-08 06:58:21.642114+00	admin@hrms.local	2026-12-08 06:58:21.642114+00	admin@hrms.local	t	8237.00	2026-08-01	10	2059.00	3432.00
3	2026-12-08 06:58:23.706958+00	admin@hrms.local	2026-12-08 06:58:23.706958+00	admin@hrms.local	t	9797.00	2026-08-01	11	2449.00	4082.00
4	2026-12-08 06:58:25.754155+00	admin@hrms.local	2026-12-08 06:58:25.754155+00	admin@hrms.local	t	8237.00	2026-08-01	12	2059.00	3432.00
5	2026-12-08 06:58:27.826759+00	admin@hrms.local	2026-12-08 06:58:27.826759+00	admin@hrms.local	t	7457.00	2026-08-01	13	1864.00	3107.00
6	2026-12-08 06:58:29.885241+00	admin@hrms.local	2026-12-08 06:58:29.885241+00	admin@hrms.local	t	9017.00	2026-08-01	14	2254.00	3757.00
7	2026-12-08 06:58:31.947271+00	admin@hrms.local	2026-12-08 06:58:31.947271+00	admin@hrms.local	t	9017.00	2026-08-01	15	2254.00	3757.00
8	2026-12-08 06:58:33.994607+00	admin@hrms.local	2026-12-08 06:58:33.994607+00	admin@hrms.local	t	7457.00	2026-08-01	16	1864.00	3107.00
9	2026-12-08 06:58:36.056138+00	admin@hrms.local	2026-12-08 06:58:36.056138+00	admin@hrms.local	t	8237.00	2026-08-01	17	2059.00	3432.00
10	2026-12-08 06:58:38.092221+00	admin@hrms.local	2026-12-08 06:58:38.092221+00	admin@hrms.local	t	9797.00	2026-08-01	18	2449.00	4082.00
\.


--
-- Data for Name: shifts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.shifts (id, created_at, created_by, updated_at, updated_by, active, end_time, name, standard_minutes, start_time) FROM stdin;
\.


--
-- Data for Name: sub_locations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.sub_locations (id, created_at, created_by, updated_at, updated_by, active, location_id, name, latitude, longitude) FROM stdin;
2	2026-11-24 15:04:10.366489+00	admin@hrms.local	2026-11-24 15:18:40.408728+00	admin@hrms.local	t	2	Howrah	22.5958	88.2636
3	2026-11-24 15:20:39.063517+00	admin@hrms.local	2026-11-24 15:20:39.063517+00	admin@hrms.local	t	3	cluster1	22.3598	88.269
1	2026-11-24 15:04:10.316957+00	admin@hrms.local	2026-11-24 15:26:17.3684+00	admin@hrms.local	t	1	Khandagiri	20.2547	85.7792
4	2026-11-24 15:27:11.244531+00	admin@hrms.local	2026-11-24 15:27:11.244531+00	admin@hrms.local	t	1	jayadev vihar	10.789	8
5	2026-12-05 11:37:34.371264+00	admin@hrms.local	2026-12-05 11:37:34.371264+00	admin@hrms.local	t	4	site 1	90	90
\.


--
-- Data for Name: ticket_comments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ticket_comments (id, created_at, created_by, updated_at, updated_by, author_user_id, message, ticket_id) FROM stdin;
\.


--
-- Data for Name: tickets; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.tickets (id, created_at, created_by, updated_at, updated_by, assigned_user_id, category, description, priority, raised_by_user_id, status, subject, ticket_no) FROM stdin;
1	2026-09-26 11:26:19.577405+00	admin@hrms.local	2026-09-26 11:27:47.014663+00	admin@hrms.local	\N	HR	Missing payslip	MEDIUM	1	RESOLVED	Payslip issue	TKT-1790421979574
\.


--
-- Data for Name: timesheets; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.timesheets (id, created_at, created_by, updated_at, updated_by, approver_user_id, employee_id, overtime_minutes, status, total_minutes, week_start) FROM stdin;
\.


--
-- Data for Name: travel_requests; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.travel_requests (id, created_at, created_by, updated_at, updated_by, approver_user_id, employee_id, estimated_cost, from_date, from_location, mode, purpose, status, to_date, to_location) FROM stdin;
\.


--
-- Data for Name: user_roles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.user_roles (user_id, role_id) FROM stdin;
1	1
2	5
3	5
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, employee_code, email, phone_number, password_hash, full_name, enabled, account_locked, mfa_enabled, mfa_secret, failed_login_attempts, lock_expires_at, password_updated_at, last_login_at, created_at, updated_at, created_by, updated_by, must_change_password, role) FROM stdin;
15	AE000016	smita.patra@testdata.local	9899106819	$2a$10$01SavfybvXg2cla4junoxeOho4K2U5sfzsn31uXbBFybbPFcaIXyu	Smita Patra	t	f	f	\N	0	\N	\N	\N	2026-12-08 06:58:17.528237	2026-12-08 06:58:17.528237	admin@hrms.local	admin@hrms.local	t	EMPLOYEE
1	ADMIN001	admin@hrms.local	+10000000000	$2a$10$q17FEOwej5ZekK4YU9.uQODLNpTg.p2QPIdbhD4jzSilJpwNgYBU2	System Administrator	t	f	f	\N	0	\N	2026-09-26 11:03:51.573578	2026-12-08 09:13:32.602125	2026-09-26 11:03:51.577577	2026-12-08 09:13:33.169151	system	system	f	SUPER_ADMIN
3	AE000005	prasanjit.palai@test.com	\N	$2a$10$VdvtOaNSLqAhSFNADP2i8.ojCZszJf1G17rkYzkFLniXJe6Z0ygqG	Prabhat dash	t	f	f	\N	0	\N	2026-11-25 07:16:16.879636	2026-11-25 07:16:46.069228	2026-11-24 17:20:30.603074	2026-11-25 07:16:46.076241	admin@hrms.local	system	f	ADMIN
6	AE000007	rakesh.mohanty@testdata.local	9825988000	$2a$10$YrCKysxcLxmkCAUP94dsX.7EqMMiltH2bbtGbfVz2gwz3uQdKSwJW	Rakesh Mohanty	t	f	f	\N	0	\N	\N	\N	2026-12-08 06:57:58.233774	2026-12-08 06:57:58.233774	admin@hrms.local	admin@hrms.local	t	EMPLOYEE
7	AE000008	sunita.behera@testdata.local	9866453983	$2a$10$FI20W90fjNPyamkcR5at5OapJnFX8dkHNBZqGgvtPOw1I2FOxOn6q	Sunita Behera	t	f	f	\N	0	\N	\N	\N	2026-12-08 06:58:00.373037	2026-12-08 06:58:00.373037	admin@hrms.local	admin@hrms.local	t	EMPLOYEE
8	AE000009	debashis.panda@testdata.local	9870351650	$2a$10$s/m0VEFnt0LJLjxhW6cXBOLxwv6AraKDo81z7T8iLWG8ayR/Ciay2	Debashis Panda	t	f	f	\N	0	\N	\N	\N	2026-12-08 06:58:02.532329	2026-12-08 06:58:02.532329	admin@hrms.local	admin@hrms.local	t	EMPLOYEE
4	AE000003	niroj@gmail.com	123456789	$2a$10$VaP/QFZ7ry7DVD6y2fg0Ie537F0JBIULmyCC1JCzw0AmDy17WjZNC	Niroj Kumar	t	f	f	\N	0	\N	2026-11-25 07:21:17.398757	2026-11-25 07:21:31.571164	2026-11-25 07:20:38.529662	2026-11-25 07:21:31.576692	admin@hrms.local	system	f	EMPLOYEE
9	AE000010	anita.sahoo@testdata.local	9860512102	$2a$10$xgNGyC6e85L86i4rv8OVmefm2QWp8rawMtEDqKy5FPLpyC23em2XK	Anita Sahoo	t	f	f	\N	0	\N	\N	\N	2026-12-08 06:58:04.685137	2026-12-08 06:58:04.685137	admin@hrms.local	admin@hrms.local	t	EMPLOYEE
10	AE000011	manoj.das@testdata.local	9859505484	$2a$10$SFyqoDHFEIHOOCb5M38Sver6LPOpCn7TWvAiNmxKy.YxY0Bq4Fa3O	Manoj Das	t	f	f	\N	0	\N	\N	\N	2026-12-08 06:58:06.823129	2026-12-08 06:58:06.823129	admin@hrms.local	admin@hrms.local	t	EMPLOYEE
2	AE000006	BhoiSatyabrata11@gmail.com	9658568860	$2a$10$Kz07dLasGLAieDjMFXmKpeh/tUh2mT9iAXvpPwitnhapdyoxPwOaS	Satyabrata1 Bhoi	t	f	f	\N	0	\N	2026-12-05 11:34:23.311373	2026-11-26 06:43:52.886292	2026-11-24 17:15:29.079251	2026-12-05 11:34:23.355911	admin@hrms.local	admin@hrms.local	t	EMPLOYEE
5	AE000004	niroj1@gmail.com	\N	$2a$10$MexvsFffCdIQE8wj4gblWukc7jJoE42M/yU4HBSpJ6LHD4nWkzbl6	Niroj Kumar	f	f	f	\N	0	\N	\N	\N	2026-12-05 11:35:39.900443	2026-12-05 11:35:39.900443	admin@hrms.local	admin@hrms.local	t	EMPLOYEE
11	AE000012	priyanka.nayak@testdata.local	9867102035	$2a$10$IiRyftEioEt.7LR4Ickqv.7b/r4eAwDyOESyHGm0uCVbiRmXvPvmW	Priyanka Nayak	t	f	f	\N	0	\N	\N	\N	2026-12-08 06:58:08.972624	2026-12-08 06:58:08.972624	admin@hrms.local	admin@hrms.local	t	EMPLOYEE
12	AE000013	subrat.rout@testdata.local	9899990712	$2a$10$YSWK5hXbTxiTo5K5UgqlWe.oVtu04Xb1v9CGhs6UicABCbDcrviNS	Subrat Rout	t	f	f	\N	0	\N	\N	\N	2026-12-08 06:58:11.122724	2026-12-08 06:58:11.122724	admin@hrms.local	admin@hrms.local	t	EMPLOYEE
13	AE000014	lopamudra.mishra@testdata.local	9873002611	$2a$10$NdY87m19T/2E9TBdvr0TS.VAVRz.aIXCselfZ8vGg4suIJEi8WB/a	Lopamudra Mishra	t	f	f	\N	0	\N	\N	\N	2026-12-08 06:58:13.273004	2026-12-08 06:58:13.273004	admin@hrms.local	admin@hrms.local	t	EMPLOYEE
14	AE000015	bikash.jena@testdata.local	9897998874	$2a$10$or298bfq6xn7oDZnePBr5uhsstS7TX6Fqi7UoqhygGpHZW/YHfdja	Bikash Jena	t	f	f	\N	0	\N	\N	\N	2026-12-08 06:58:15.409869	2026-12-08 06:58:15.409869	admin@hrms.local	admin@hrms.local	t	EMPLOYEE
\.


--
-- Name: asset_events_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.asset_events_id_seq', 33, true);


--
-- Name: assets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.assets_id_seq', 16, true);


--
-- Name: attendance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attendance_id_seq', 1434, true);


--
-- Name: business_partners_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.business_partners_id_seq', 4, true);


--
-- Name: candidate_verifications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.candidate_verifications_id_seq', 1, false);


--
-- Name: candidates_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.candidates_id_seq', 5, true);


--
-- Name: claim_attachments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.claim_attachments_id_seq', 3, true);


--
-- Name: client_invoices_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.client_invoices_id_seq', 11, true);


--
-- Name: departments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.departments_id_seq', 6, true);


--
-- Name: designations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.designations_id_seq', 8, true);


--
-- Name: device_bindings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.device_bindings_id_seq', 1, false);


--
-- Name: employee_code_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.employee_code_seq', 16, true);


--
-- Name: employee_documents_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.employee_documents_id_seq', 1, false);


--
-- Name: employee_status_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.employee_status_history_id_seq', 1, true);


--
-- Name: employees_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.employees_id_seq', 18, true);


--
-- Name: expense_claims_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.expense_claims_id_seq', 25, true);


--
-- Name: faqs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.faqs_id_seq', 1, false);


--
-- Name: full_final_settlements_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.full_final_settlements_id_seq', 1, false);


--
-- Name: geo_fences_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.geo_fences_id_seq', 1, false);


--
-- Name: goals_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.goals_id_seq', 1, true);


--
-- Name: holidays_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.holidays_id_seq', 9, true);


--
-- Name: inventory_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.inventory_items_id_seq', 11, true);


--
-- Name: inventory_transactions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.inventory_transactions_id_seq', 27, true);


--
-- Name: leave_balances_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.leave_balances_id_seq', 24, true);


--
-- Name: leave_requests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.leave_requests_id_seq', 24, true);


--
-- Name: leave_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.leave_types_id_seq', 3, true);


--
-- Name: locations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.locations_id_seq', 4, true);


--
-- Name: login_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.login_history_id_seq', 99, true);


--
-- Name: offers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.offers_id_seq', 1, false);


--
-- Name: organizations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.organizations_id_seq', 1, true);


--
-- Name: payroll_runs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.payroll_runs_id_seq', 3, true);


--
-- Name: payslips_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.payslips_id_seq', 30, true);


--
-- Name: performance_reviews_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.performance_reviews_id_seq', 1, false);


--
-- Name: permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.permissions_id_seq', 29, true);


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.refresh_tokens_id_seq', 188, true);


--
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.roles_id_seq', 7, true);


--
-- Name: salary_structures_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.salary_structures_id_seq', 10, true);


--
-- Name: shifts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.shifts_id_seq', 1, false);


--
-- Name: sub_locations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.sub_locations_id_seq', 5, true);


--
-- Name: ticket_comments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.ticket_comments_id_seq', 1, false);


--
-- Name: tickets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.tickets_id_seq', 1, true);


--
-- Name: timesheets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.timesheets_id_seq', 1, false);


--
-- Name: travel_requests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.travel_requests_id_seq', 1, false);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 15, true);


--
-- Name: asset_events asset_events_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asset_events
    ADD CONSTRAINT asset_events_pkey PRIMARY KEY (id);


--
-- Name: assets assets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.assets
    ADD CONSTRAINT assets_pkey PRIMARY KEY (id);


--
-- Name: attendance attendance_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_pkey PRIMARY KEY (id);


--
-- Name: business_partners business_partners_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.business_partners
    ADD CONSTRAINT business_partners_pkey PRIMARY KEY (id);


--
-- Name: candidate_verifications candidate_verifications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.candidate_verifications
    ADD CONSTRAINT candidate_verifications_pkey PRIMARY KEY (id);


--
-- Name: candidates candidates_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.candidates
    ADD CONSTRAINT candidates_pkey PRIMARY KEY (id);


--
-- Name: claim_attachments claim_attachments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.claim_attachments
    ADD CONSTRAINT claim_attachments_pkey PRIMARY KEY (id);


--
-- Name: client_invoices client_invoices_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.client_invoices
    ADD CONSTRAINT client_invoices_pkey PRIMARY KEY (id);


--
-- Name: company_profile company_profile_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.company_profile
    ADD CONSTRAINT company_profile_pkey PRIMARY KEY (id);


--
-- Name: departments departments_org_id_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_org_id_code_key UNIQUE (org_id, code);


--
-- Name: departments departments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_pkey PRIMARY KEY (id);


--
-- Name: designations designations_org_id_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.designations
    ADD CONSTRAINT designations_org_id_code_key UNIQUE (org_id, code);


--
-- Name: designations designations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.designations
    ADD CONSTRAINT designations_pkey PRIMARY KEY (id);


--
-- Name: device_bindings device_bindings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.device_bindings
    ADD CONSTRAINT device_bindings_pkey PRIMARY KEY (id);


--
-- Name: employee_documents employee_documents_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_documents
    ADD CONSTRAINT employee_documents_pkey PRIMARY KEY (id);


--
-- Name: employee_status_history employee_status_history_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_status_history
    ADD CONSTRAINT employee_status_history_pkey PRIMARY KEY (id);


--
-- Name: employees employees_employee_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_employee_code_key UNIQUE (employee_code);


--
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_pkey PRIMARY KEY (id);


--
-- Name: employees employees_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_user_id_key UNIQUE (user_id);


--
-- Name: expense_claims expense_claims_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.expense_claims
    ADD CONSTRAINT expense_claims_pkey PRIMARY KEY (id);


--
-- Name: faqs faqs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.faqs
    ADD CONSTRAINT faqs_pkey PRIMARY KEY (id);


--
-- Name: full_final_settlements full_final_settlements_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.full_final_settlements
    ADD CONSTRAINT full_final_settlements_pkey PRIMARY KEY (id);


--
-- Name: geo_fences geo_fences_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.geo_fences
    ADD CONSTRAINT geo_fences_pkey PRIMARY KEY (id);


--
-- Name: goals goals_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.goals
    ADD CONSTRAINT goals_pkey PRIMARY KEY (id);


--
-- Name: holidays holidays_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.holidays
    ADD CONSTRAINT holidays_pkey PRIMARY KEY (id);


--
-- Name: inventory_items inventory_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_items
    ADD CONSTRAINT inventory_items_pkey PRIMARY KEY (id);


--
-- Name: inventory_transactions inventory_transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_transactions
    ADD CONSTRAINT inventory_transactions_pkey PRIMARY KEY (id);


--
-- Name: invoice_sequences invoice_sequences_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.invoice_sequences
    ADD CONSTRAINT invoice_sequences_pkey PRIMARY KEY (prefix);


--
-- Name: leave_balances leave_balances_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_balances
    ADD CONSTRAINT leave_balances_pkey PRIMARY KEY (id);


--
-- Name: leave_requests leave_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_requests
    ADD CONSTRAINT leave_requests_pkey PRIMARY KEY (id);


--
-- Name: leave_types leave_types_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_types
    ADD CONSTRAINT leave_types_pkey PRIMARY KEY (id);


--
-- Name: locations locations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.locations
    ADD CONSTRAINT locations_pkey PRIMARY KEY (id);


--
-- Name: login_history login_history_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.login_history
    ADD CONSTRAINT login_history_pkey PRIMARY KEY (id);


--
-- Name: offers offers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.offers
    ADD CONSTRAINT offers_pkey PRIMARY KEY (id);


--
-- Name: organizations organizations_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.organizations
    ADD CONSTRAINT organizations_code_key UNIQUE (code);


--
-- Name: organizations organizations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.organizations
    ADD CONSTRAINT organizations_pkey PRIMARY KEY (id);


--
-- Name: payroll_runs payroll_runs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payroll_runs
    ADD CONSTRAINT payroll_runs_pkey PRIMARY KEY (id);


--
-- Name: payslips payslips_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payslips
    ADD CONSTRAINT payslips_pkey PRIMARY KEY (id);


--
-- Name: performance_reviews performance_reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.performance_reviews
    ADD CONSTRAINT performance_reviews_pkey PRIMARY KEY (id);


--
-- Name: permissions permissions_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_code_key UNIQUE (code);


--
-- Name: permissions permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_token_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.refresh_tokens
    ADD CONSTRAINT refresh_tokens_token_key UNIQUE (token);


--
-- Name: role_permissions role_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_pkey PRIMARY KEY (role_id, permission_id);


--
-- Name: roles roles_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_name_key UNIQUE (name);


--
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- Name: salary_structures salary_structures_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.salary_structures
    ADD CONSTRAINT salary_structures_pkey PRIMARY KEY (id);


--
-- Name: shifts shifts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shifts
    ADD CONSTRAINT shifts_pkey PRIMARY KEY (id);


--
-- Name: sub_locations sub_locations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sub_locations
    ADD CONSTRAINT sub_locations_pkey PRIMARY KEY (id);


--
-- Name: ticket_comments ticket_comments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ticket_comments
    ADD CONSTRAINT ticket_comments_pkey PRIMARY KEY (id);


--
-- Name: tickets tickets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_pkey PRIMARY KEY (id);


--
-- Name: timesheets timesheets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.timesheets
    ADD CONSTRAINT timesheets_pkey PRIMARY KEY (id);


--
-- Name: travel_requests travel_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_requests
    ADD CONSTRAINT travel_requests_pkey PRIMARY KEY (id);


--
-- Name: locations uk6hqs5es015e40p55e787baus5; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.locations
    ADD CONSTRAINT uk6hqs5es015e40p55e787baus5 UNIQUE (org_id, name);


--
-- Name: sub_locations uk6tly7lcoetihao801uad225fj; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sub_locations
    ADD CONSTRAINT uk6tly7lcoetihao801uad225fj UNIQUE (location_id, name);


--
-- Name: client_invoices uk_5tj8um6i3el6el01ivh6tyrt7; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.client_invoices
    ADD CONSTRAINT uk_5tj8um6i3el6el01ivh6tyrt7 UNIQUE (invoice_no);


--
-- Name: assets uk_7oxxmnqjv684kldj3mxdhbpf9; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.assets
    ADD CONSTRAINT uk_7oxxmnqjv684kldj3mxdhbpf9 UNIQUE (asset_tag);


--
-- Name: leave_types uk_c7knnvg6a1wkmt3f2gciae83e; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_types
    ADD CONSTRAINT uk_c7knnvg6a1wkmt3f2gciae83e UNIQUE (code);


--
-- Name: inventory_items uk_cbvla1feqc1nmsbulltjgfuge; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_items
    ADD CONSTRAINT uk_cbvla1feqc1nmsbulltjgfuge UNIQUE (item_code);


--
-- Name: shifts uk_gfu9ryi8c4s0xx7cteo4d562a; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shifts
    ADD CONSTRAINT uk_gfu9ryi8c4s0xx7cteo4d562a UNIQUE (name);


--
-- Name: business_partners uk_hcfem16q9637ob97oevk6ssy1; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.business_partners
    ADD CONSTRAINT uk_hcfem16q9637ob97oevk6ssy1 UNIQUE (code);


--
-- Name: tickets uk_k466s0sgehtr5h6hifxp23dt; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT uk_k466s0sgehtr5h6hifxp23dt UNIQUE (ticket_no);


--
-- Name: claim_attachments uk_qs7yixsi1hla8haj867v2qpu8; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.claim_attachments
    ADD CONSTRAINT uk_qs7yixsi1hla8haj867v2qpu8 UNIQUE (stored_name);


--
-- Name: departments ukewebvhp63g6orf7t5u3mvcpnu; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT ukewebvhp63g6orf7t5u3mvcpnu UNIQUE (org_id, code);


--
-- Name: designations ukr4obphll11nrywjrkj1lqf9p3; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.designations
    ADD CONSTRAINT ukr4obphll11nrywjrkj1lqf9p3 UNIQUE (org_id, code);


--
-- Name: attendance uq_attendance_emp_date; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT uq_attendance_emp_date UNIQUE (employee_id, attendance_date);


--
-- Name: holidays uq_holiday_date; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.holidays
    ADD CONSTRAINT uq_holiday_date UNIQUE (holiday_date);


--
-- Name: leave_balances uq_leave_balance; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_balances
    ADD CONSTRAINT uq_leave_balance UNIQUE (employee_id, leave_type_id, leave_year);


--
-- Name: payroll_runs uq_payroll_run; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payroll_runs
    ADD CONSTRAINT uq_payroll_run UNIQUE (run_month, run_year);


--
-- Name: payslips uq_payslip; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payslips
    ADD CONSTRAINT uq_payslip UNIQUE (employee_id, run_id);


--
-- Name: timesheets uq_timesheet_emp_week; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.timesheets
    ADD CONSTRAINT uq_timesheet_emp_week UNIQUE (employee_id, week_start);


--
-- Name: user_roles user_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_pkey PRIMARY KEY (user_id, role_id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_employee_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_employee_code_key UNIQUE (employee_code);


--
-- Name: users users_phone_number_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_phone_number_key UNIQUE (phone_number);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: idx_asset_assignee; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_asset_assignee ON public.assets USING btree (assigned_employee_id);


--
-- Name: idx_asset_event_asset; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_asset_event_asset ON public.asset_events USING btree (asset_id);


--
-- Name: idx_asset_event_employee; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_asset_event_employee ON public.asset_events USING btree (employee_id);


--
-- Name: idx_asset_tag; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_asset_tag ON public.assets USING btree (asset_tag);


--
-- Name: idx_attendance_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_attendance_date ON public.attendance USING btree (attendance_date);


--
-- Name: idx_attendance_emp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_attendance_emp ON public.attendance USING btree (employee_id);


--
-- Name: idx_cand_verif_candidate; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_cand_verif_candidate ON public.candidate_verifications USING btree (candidate_id);


--
-- Name: idx_candidate_email; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_candidate_email ON public.candidates USING btree (email);


--
-- Name: idx_candidate_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_candidate_status ON public.candidates USING btree (status);


--
-- Name: idx_claim_attachment_claim; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_claim_attachment_claim ON public.claim_attachments USING btree (claim_id);


--
-- Name: idx_claim_emp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_claim_emp ON public.expense_claims USING btree (employee_id);


--
-- Name: idx_claim_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_claim_status ON public.expense_claims USING btree (status);


--
-- Name: idx_client_invoice_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_client_invoice_date ON public.client_invoices USING btree (invoice_date);


--
-- Name: idx_device_emp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_device_emp ON public.device_bindings USING btree (employee_id);


--
-- Name: idx_emp_doc_employee; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_emp_doc_employee ON public.employee_documents USING btree (employee_id);


--
-- Name: idx_employee_code; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_employee_code ON public.employees USING btree (employee_code);


--
-- Name: idx_employee_dept; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_employee_dept ON public.employees USING btree (department_id);


--
-- Name: idx_employee_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_employee_status ON public.employees USING btree (status);


--
-- Name: idx_fnf_emp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_fnf_emp ON public.full_final_settlements USING btree (employee_id);


--
-- Name: idx_goal_emp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_goal_emp ON public.goals USING btree (employee_id);


--
-- Name: idx_inv_tx_employee; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_inv_tx_employee ON public.inventory_transactions USING btree (employee_id);


--
-- Name: idx_inv_tx_item; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_inv_tx_item ON public.inventory_transactions USING btree (item_id);


--
-- Name: idx_inventory_code; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_inventory_code ON public.inventory_items USING btree (item_code);


--
-- Name: idx_leave_req_emp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_leave_req_emp ON public.leave_requests USING btree (employee_id);


--
-- Name: idx_leave_req_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_leave_req_status ON public.leave_requests USING btree (status);


--
-- Name: idx_login_history_user; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_login_history_user ON public.login_history USING btree (user_id);


--
-- Name: idx_offer_candidate; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_offer_candidate ON public.offers USING btree (candidate_id);


--
-- Name: idx_partner_kind; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_partner_kind ON public.business_partners USING btree (kind);


--
-- Name: idx_payslip_emp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_payslip_emp ON public.payslips USING btree (employee_id);


--
-- Name: idx_refresh_token; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_refresh_token ON public.refresh_tokens USING btree (token);


--
-- Name: idx_review_emp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_review_emp ON public.performance_reviews USING btree (employee_id);


--
-- Name: idx_salary_emp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_salary_emp ON public.salary_structures USING btree (employee_id);


--
-- Name: idx_status_history_employee; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_status_history_employee ON public.employee_status_history USING btree (employee_id);


--
-- Name: idx_ticket_assignee; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_ticket_assignee ON public.tickets USING btree (assigned_user_id);


--
-- Name: idx_ticket_comment_ticket; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_ticket_comment_ticket ON public.ticket_comments USING btree (ticket_id);


--
-- Name: idx_ticket_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_ticket_status ON public.tickets USING btree (status);


--
-- Name: idx_travel_emp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_travel_emp ON public.travel_requests USING btree (employee_id);


--
-- Name: idx_users_email; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_users_email ON public.users USING btree (email);


--
-- Name: idx_users_employee_code; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_users_employee_code ON public.users USING btree (employee_code);


--
-- Name: idx_users_phone; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_users_phone ON public.users USING btree (phone_number);


--
-- Name: departments departments_org_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_org_id_fkey FOREIGN KEY (org_id) REFERENCES public.organizations(id);


--
-- Name: departments departments_parent_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_parent_department_id_fkey FOREIGN KEY (parent_department_id) REFERENCES public.departments(id);


--
-- Name: designations designations_org_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.designations
    ADD CONSTRAINT designations_org_id_fkey FOREIGN KEY (org_id) REFERENCES public.organizations(id);


--
-- Name: employee_documents employee_documents_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_documents
    ADD CONSTRAINT employee_documents_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employees(id);


--
-- Name: employees employees_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id);


--
-- Name: employees employees_designation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_designation_id_fkey FOREIGN KEY (designation_id) REFERENCES public.designations(id);


--
-- Name: employees employees_org_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_org_id_fkey FOREIGN KEY (org_id) REFERENCES public.organizations(id);


--
-- Name: employees employees_reporting_manager_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_reporting_manager_id_fkey FOREIGN KEY (reporting_manager_id) REFERENCES public.employees(id);


--
-- Name: employees employees_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: employee_status_history fkhlbq783305dad4jvun8xudjw9; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_status_history
    ADD CONSTRAINT fkhlbq783305dad4jvun8xudjw9 FOREIGN KEY (employee_id) REFERENCES public.employees(id);


--
-- Name: role_permissions role_permissions_permission_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_permission_id_fkey FOREIGN KEY (permission_id) REFERENCES public.permissions(id) ON DELETE CASCADE;


--
-- Name: role_permissions role_permissions_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_role_id_fkey FOREIGN KEY (role_id) REFERENCES public.roles(id) ON DELETE CASCADE;


--
-- Name: user_roles user_roles_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_role_id_fkey FOREIGN KEY (role_id) REFERENCES public.roles(id) ON DELETE CASCADE;


--
-- Name: user_roles user_roles_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

