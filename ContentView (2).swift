import SwiftUI

struct ContentView: View {

    // MARK: - Datos (Tu información detallada)
    let nombre: String = "Federico D. Macias"
    let ubicacion: String = "Heidelberg, DE"
    let edad: Int = 22

    let contacto: [(label: String, value: String)] = [
        ("Email", "federico.macias_orozco@stud.uni-heidelberg.de"),
        ("Tel", "(+49) 157-35341083"),
        ("LinkedIn", "linkedin.com/in/federico-d-macias")
    ]

    let perfil: String = "Business-driven CS/Linguistics & Software Engineering student with experience in IT consulting, tenders, and cross-border PM; skilled in Python, SQL, Java, and fine-tuning LLMs for NLP/data solutions."

    let education: [(title: String, detail: String, date: String)] = [
        ("University of Heidelberg", "Computer Science (BS) & Computer Linguistics (BA)", "Apr 2023 – Aug 2026"),
        ("TecMilenio University", "Software Development Engineering (BS) — GPA: 93/100", "Jan 2021 – Dec 2027")
    ]

    let experience: [(title: String, place: String, date: String, bullets: [String])] = [
        ("Nextise GmbH — Project Management Intern", "Stuttgart, Germany", "May 2025 – Jun 2025", [
            "Supported collaboration between programming team (Cameroon) and sales division (Germany).",
            "Translated client needs into technical requirements."
        ]),
        ("Computation BYTE — IT Consultant", "Mexico City, Mexico", "Jun 2020 – Apr 2025", [
            "DIF Web-App DB (€120k+): supervised field-testing and implementation.",
            "Creel Airport Security (€50k+): managed logistics and federal tender."
        ])
    ]

    let projects: [(name: String, tech: String, bullets: [String])] = [
        ("Transformers T5 Fine-Tuning", "TensorFlow, transformers, SHAP", [
            "Fine-tuned T5 on 33,000+ noun compounds; improved performance to 90%+ F1.",
            "SHAP token explainability + metric visualizations."
        ]),
        ("Stock Trend Prediction", "Python, PyTorch, Optuna", [
            "Built pipeline with ~9,200 daily samples + 80,000+ tweets.",
            "Engineered 36+ features; benchmarked LSTM/BiLSTM/1D-CNN."
        ])
    ]

    let skills: [String] = ["Python", "SQL", "Java", "C++", "R", "PyTorch", "TensorFlow", "Pandas", "NumPy", "GitHub"]

    var body: some View {
        TabView {
            EducacionView(nombre: nombre, ubicacion: ubicacion, contacto: contacto, education: education)
                .tabItem {
                    Label("Educación", systemImage: "book.closed")
                }
            ExperienciaView(nombre: nombre, ubicacion: ubicacion, contacto: contacto, experience: experience)
                .tabItem {
                    Label("Experiencia", systemImage: "briefcase")
                }
            HabilidadesView(nombre: nombre, ubicacion: ubicacion, contacto: contacto, skills: skills)
                .tabItem {
                    Label("Habilidades", systemImage: "star.circle")
                }
        }
    }
}

struct HeaderView: View {
    let nombre: String
    let ubicacion: String
    let contacto: [(label: String, value: String)]

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 70, height: 70)
                    .foregroundStyle(.secondary)

                Image("profile")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 70, height: 70)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.white.opacity(0.4), lineWidth: 1.5))
                    .shadow(color: Color.black.opacity(0.3), radius: 4, x: 0, y: 2)
            }
            VStack(alignment: .leading, spacing: 6) {
                Text(nombre)
                    .font(.title2.bold())
                    .foregroundColor(.primary)
                Text(ubicacion)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                HStack(spacing: 12) {
                    if contacto.count > 0 {
                        Text(contacto[0].value)
                            .foregroundColor(.blue)
                            .font(.footnote)
                            .lineLimit(1)
                            .truncationMode(.tail)
                            .onTapGesture {
                                // No action specified
                            }
                    }
                    if contacto.count > 1 {
                        Text(contacto[1].value)
                            .foregroundColor(.blue)
                            .font(.footnote)
                            .lineLimit(1)
                            .truncationMode(.tail)
                            .onTapGesture {
                                // No action specified
                            }
                    }
                }
            }
            Spacer()
        }
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color.white.opacity(0.15), lineWidth: 1)
                .shadow(color: Color.black.opacity(0.1), radius: 3, x: 0, y: 2)
        )
        .padding(.horizontal)
    }
}

struct EducacionView: View {
    let nombre: String
    let ubicacion: String
    let contacto: [(label: String, value: String)]
    let education: [(title: String, detail: String, date: String)]

    var body: some View {
        NavigationStack {
            ZStack {
                Color(.sRGBLinear, white: 0.97, opacity: 1)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 16) {
                        HeaderView(nombre: nombre, ubicacion: ubicacion, contacto: contacto)

                        ForEach(education, id: \.title) { edu in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(edu.title)
                                    .font(.headline.bold())
                                Text(edu.detail)
                                    .font(.subheadline)
                                Text(edu.date)
                                    .font(.caption)
                            }
                            .foregroundColor(.primary)
                            .padding()
                            .background(.thinMaterial)
                            .cornerRadius(12)
                            .padding(.horizontal)
                            .listRowBackground(Color.clear)
                        }
                        Spacer(minLength: 10)
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("Educación")
        }
    }
}

struct ExperienciaView: View {
    let nombre: String
    let ubicacion: String
    let contacto: [(label: String, value: String)]
    let experience: [(title: String, place: String, date: String, bullets: [String])]

    var body: some View {
        NavigationStack {
            ZStack {
                Color(.sRGBLinear, white: 0.97, opacity: 1)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 16) {
                        HeaderView(nombre: nombre, ubicacion: ubicacion, contacto: contacto)

                        ForEach(experience, id: \.title) { exp in
                            VStack(alignment: .leading, spacing: 8) {
                                Text(exp.title)
                                    .font(.title3.bold())
                                Text(exp.place)
                                    .font(.subheadline.italic())
                                Text(exp.date)
                                    .font(.caption)
                                ForEach(exp.bullets.prefix(3), id: \.self) { bullet in
                                    Text("• \(bullet)")
                                        .font(.footnote)
                                }
                            }
                            .foregroundColor(.primary)
                            .padding()
                            .background(.thinMaterial)
                            .cornerRadius(16)
                            .shadow(color: Color.black.opacity(0.08), radius: 2, x: 0, y: 1)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal)
                        }
                        Spacer(minLength: 10)
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("Experiencia")
        }
    }
}

struct HabilidadesView: View {
    let nombre: String
    let ubicacion: String
    let contacto: [(label: String, value: String)]
    let skills: [String]
    let columns = [GridItem(.adaptive(minimum: 90), spacing: 12)]

    var body: some View {
        NavigationStack {
            ZStack {
                Color(.sRGBLinear, white: 0.97, opacity: 1)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 16) {
                        HeaderView(nombre: nombre, ubicacion: ubicacion, contacto: contacto)

                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(skills, id: \.self) { skill in
                                Text(skill)
                                    .font(.headline.bold())
                                    .foregroundColor(.primary)
                                    .padding(.vertical, 10)
                                    .padding(.horizontal, 16)
                                    .background(.ultraThinMaterial)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20)
                                            .stroke(Color.black.opacity(0.06), lineWidth: 1)
                                    )
                                    .shadow(color: Color.black.opacity(0.08), radius: 1, x: 0, y: 1)
                            }
                        }
                        .padding(.horizontal)
                        Spacer(minLength: 10)
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("Habilidades")
        }
    }
}

#Preview {
    ContentView()
}
