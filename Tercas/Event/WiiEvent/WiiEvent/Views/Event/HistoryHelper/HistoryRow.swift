//
//  HistoryRow.swift
//  WiiEvent
//
//  Created by Wiipuri Developer on 15.06.2025.
//

import SwiftUI


struct HistoryRow: View {
    @EnvironmentObject var historyModel: HistoryModel
    
    let history: History
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            
            Text(DateFormatter.normalDate.string(from: history.date))
                .foregroundStyle(.blue).bold()
            
            HStack(alignment: .top) {
                Group {
                    sendLetterSection
                    recvLetterSection
                }
                .overlay {
                    RoundedRectangle(cornerRadius: 3, style: .continuous)
                        .fill(.clear)
                        .stroke(Color.secondary.opacity(0.5), lineWidth: 1)
                }
            }
            
            historySection
        }
        .padding()
    }
    
    @ViewBuilder
    private var sendLetterSection: some View {
        HStack {
            VStack(alignment: .leading) {
                HStack {
                    Text("Исходящий").bold().font(.headline)
                    Image(systemName: "arrow.forward.square.fill").font(.title3)
                }
                
                Divider()
                
                if let sendManufacturerId = history.sendManufacturerId {
                    Text("send Manufacturer Id: \(sendManufacturerId)")
                }  else if let sendUnitId = history.sendUnitId {
                    Text("send Unit Id: \(sendUnitId)")
                }
                
                if let sendLetterNum = history.sendLetterNum {
                    HStack {
                        Text(sendLetterNum)
                            .font(.headline).bold()
                        if let sendLetterDate = history.sendLetterDate {
                            Text(DateFormatter.normalDate.string(from: sendLetterDate))
                                .foregroundStyle(.blue)
                        }
                    }
                }
                if let answerTo = history.answerTo {
                    Text("Answer to: \(answerTo)")
                        .foregroundStyle(.secondary)
                        .font(.callout)
                }
                if let ref = history.ref {
                    Text("Reference to: \(ref)")
                        .foregroundStyle(.secondary)
                        .font(.callout)
                }
            }
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .padding(5)
    }
    
    
    @ViewBuilder
    private var recvLetterSection: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading) {
                HStack {
                    Image(systemName: "arrow.forward.square.fill").font(.title3)
                    Text("Входящий").bold().font(.headline)
                }
                
                Divider()
                
                if let recvManufacturerId = history.recvManufacturerId {
                    Text("recv Manufacturer Id: \(recvManufacturerId)")
                }  else if let recvUnitId = history.recvUnitId {
                    Text("recv Unit Id: \(recvUnitId)")
                }
                
                if let recvLetterNum = history.recvLetterNum {
                    HStack {
                        Text(recvLetterNum)
                            .font(.headline).bold()
                        if let recvLetterDate = history.recvLetterDate {
                            Text(DateFormatter.normalDate.string(from: recvLetterDate))
                                .foregroundStyle(.blue)
                        }
                    }
                }
            }
            Spacer()
        }
        .frame(maxWidth: .infinity, )
        .padding(5)
        .overlay {
            RoundedRectangle(cornerRadius: 3, style: .continuous)
                .fill(.clear)
                .stroke(Color.secondary.opacity(0.5), lineWidth: 1)
        }
    }
    
    @ViewBuilder
    private var historySection: some View {
        VStack {
            Text(history.history)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                .bold()
                .multilineTextAlignment(.leading)
                .padding(5)
            
            if let note = history.note {
                Text(note)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.leading)
            }
        }
        .frame(maxWidth: .infinity)
    }
    
    @ViewBuilder
    private var iconBody: some View {
        HStack(alignment: .center) {
            Image(systemName: "arrow.triangle.2.circlepath")
                .resizable()
                .scaledToFit()
                .frame(width: 70, height: 70)
        }
        .frame(height: .infinity)
        .border(.black)
    }
}

#Preview(traits: .fixedLayout(width: 900, height: 300)) {
    HistoryRow(history: History.example)
        .environmentObject(EventModel.example)
        .environmentObject(HistoryModel.example)
}
