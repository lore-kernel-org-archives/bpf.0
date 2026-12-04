Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417051;
	b=2PErsP1nJiaxxo4GAiN3ntgOXUMZ3RHDd/mLic2xExEFASgsXl+WwvSTZ0q0UI7y36zW
	 JZfKKxxlKkGBmsYi0Xoml8oCuMkznZX0kXwBV7cLa0As9EH8Jno++5YKuSAIFhIht49js
	 Lb3wupGna/de28AKawbUqQsHsO55BoMR7sXnXoToKHTRB15IdNZjF3KklU/A88bsur16+
	 F6kS7i9pu0KhuQ2i6UvD3E36XOX4JHqXp7Q40mKHUtto1osniPTktyyXzjshzyawZKm+Y
	 +RdRdoQmAvN1gVDvyb8iAFQDRKGT0qVTEi4uHTemUwbcAX7hyX7B2zxnyldFkTgOTMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WhnXq8aeB0U0C6OnQQDMbtvyJ7nsiEuH2v7qbA9Mctc=;
	b=b4OlUzjT9bNQ6uOneYyq8XCaLBhvBUzMKTdHfs8pPhf/sSs16Im8XkU0z49qd1PfH3Ni
	 jN0KU2JCLGOeE+ujzYn/GGnZx0VOW00HA5i26AFmiC3RAPjO6I8yF+h7H2IYdJBAI3Or0
	 yHed96crpZk2XDKp0GfmfuHD/4naJZe0ruJNmJD3rc8XgRky2vwnX29qeDRRQowHBBBlL
	 aHqeIzm0kCWWrIguh0u1WFoZlhZFl4u9wd8zs04n+KLyqGaaQbghxmSnKD7OEG1M0Z/U2
	 vpUL1boBYyBOvKsYHIYoKc3vc8QxDKx+OMAvKzzupyqBKBNNImkDirxt7y2PP09zAPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pF6NHaF9;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBEF606A335
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 20:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EBEF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pF6NHaF9
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso912334f8f.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 12:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796417050; x=1797021850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhnXq8aeB0U0C6OnQQDMbtvyJ7nsiEuH2v7qbA9Mctc=;
        b=pF6NHaF9RmUIt+ZaCYOTHgs/gTCEcItidrspSyMtCfdruUpuVgP1igx6MYPPmjKm8+
         61Ut8/jeljLr41BCT5YMLjWOQppvCmz4KzFJizSsQ/HXJFbu0jgv61uJ9eRaX7OZw1Hd
         Omc8KvdajdL0PjK9Zw+Y1yYR0sgY7EH184mkSTgmwbTnaPN3Ie2DY+Vnx0/4u/v1VRqr
         zNsoeIX1hn3wrm3ciTQVoRB7Ew8tIthYD6o7drl3K1NrVfnIGwabBUllPHOqds5ZdFXJ
         DCfNmZPzuTWOnPPBIeGtvcifjLcCp3zn8qy5o+1EsR4EpW4liEdlHpAXEitTMv8zjnCR
         D6aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417050; x=1797021850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhnXq8aeB0U0C6OnQQDMbtvyJ7nsiEuH2v7qbA9Mctc=;
        b=Ki5ubq8aH4n1THlukVDp4EA4m5d6rTlO8d3WPmX1key2dfg8uDd0Jl0V2ouBkFDBLm
         M/tc1hxqAbr+4WLRFt8Xd9zju4X4Ov9YpUGcnqw7ElZ9tGUjwweBLV9SPDPYRITeTU2c
         n1mm5ci9AWIGvq86KGdeCDvV+aMgEWyw9m53mlzItWiT+lEbFHOYnPlfiAwO6BCLe3xS
         JwrrW1aQmIVyKBZJ4RXBNjnfbboFKe8SswJhNESf4xvIUAy3yJr60q4X9h3pGroaO9oM
         EdyIRiogdwb65wziaXrNAj+gptbxAwe8sHfMYgcAGJEMWg1OAzuZ7nt+dX2y0G1KWfc+
         zBPw==
X-Forwarded-Encrypted: i=1; AL+hErH5LM5aEAUhtPAa1tMDpD7l3ZULYy7YtnR/P4ZIKDdwavPrYhw0/zTQ0s8PAASPNN7B4Vw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+ct4V2ZVFqS+GAZVxYdJIQYyx22SPMY35DUJBCtms6WO/8Zva
	XpmX0rJ4gn2QCedqUFNt6iz1/tIqJxhNTlZabZnr03kP15RLhJC8+PCT
X-Gm-Gg: AZFdTZc9mli/itffYJkM4tr6xtF0BHHsqGx6aUVMgW9DKR+uQgBRDPfz6ynWM/rlg80
	sIDY+1zFFQTvMwFNZvS2rUeuQX96iIVtQFml65yZdZyKv3hHzQzfAmjkEMFNzTba3uDzk/zzEuw
	CKr31KOOMrFtzazrUw9y4/a0yRU9WhRAQFNEbAIOjSPmB+Xn5szCYYeb8K0X6VPpq4gfwLE3ILF
	MGwggOzOI9EdVr6u5cEDnDkvdTAQOzrbnKA6xBxWFR/t0/ckbfEFI9Iz9w9I5A35ZrtelS79pyV
	KD+UqsuPg2LOmW31KMeDTsaOr5Gnu41jlQaLhP2SWaQ7GWbLGloMEe7nQpIGmX9oP/o1s1SYsn1
	SNglkc2CRfdfTSyf4JC9Qm9A5+nOoHOEqMIuSZWmhYxXVAKYTisOyn01XOQW32vkvFglC6DkTbA
	iWQ2OYRIqZjs+kHbRseY9bbVLYTQgxprgtgl/06Sld260TFL6bNg1Agqm2xEAh2l0LjKd4xB3hH
	9dFqQ5yXoo99uJTZkIJkPVaMgB2tItDfQ4FEnEwI61NvKY/QTvqluMDilhKY26YolvVQELCsUW/
	b46SzS1tvmjyzppLF1V3kHyrEJNXLSncdU0xRb7KzWYf
X-Received: by 2002:a05:6000:4310:b0:4a7:790c:4a56 with SMTP id ffacd0b85a97d-4d1e909af5cmr6429232f8f.33.1796417049882;
        Fri, 04 Dec 2026 12:44:09 -0800 (PST)
Received: from turbo.teknoraver.net ([195.182.211.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm7851524f8f.41.2026.12.04.12.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:44:09 -0800 (PST)
From: Matteo Croce <technoboy85@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Mohsin Bashir <mohsin.bashr@gmail.com>,
	"Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v5 1/6] e1000e: clean the Tx ring from NAPI in MSI-X mode
Date: Fri,  4 Dec 2026 21:43:55 +0100
Message-ID: <20261204204400.87468-2-technoboy85@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204204400.87468-1-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In MSI-X mode, which is only used by 82574, Tx completions are processed
directly in the Tx hard interrupt handler, while in MSI and legacy
interrupt modes they are processed by the NAPI poll routine.

Freeing buffers coming from a page_pool, as it will happen with XDP_TX,
is not allowed from hard interrupt context.

Make the MSI-X Tx interrupt schedule NAPI as the Rx one does, always
clean the Tx ring from the poll routine, and re-enable both the Rx and
Tx interrupt causes when polling is complete.

Signed-off-by: Matteo Croce <technoboy85@gmail.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 32 +++++++++++-----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c55c..996bd6f5fa83 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -1934,18 +1934,17 @@ static irqreturn_t e1000_intr_msix_tx(int __always_unused irq, void *data)
 {
 	struct net_device *netdev = data;
 	struct e1000_adapter *adapter = netdev_priv(netdev);
-	struct e1000_hw *hw = &adapter->hw;
-	struct e1000_ring *tx_ring = adapter->tx_ring;
-
-	adapter->total_tx_bytes = 0;
-	adapter->total_tx_packets = 0;
-
-	if (!e1000_clean_tx_irq(tx_ring))
-		/* Ring was not completely cleaned, so fire another interrupt */
-		ew32(ICS, tx_ring->ims_val);
 
-	if (!test_bit(__E1000_DOWN, &adapter->state))
-		ew32(IMS, adapter->tx_ring->ims_val);
+	/* Tx completions are processed in NAPI context, the Tx interrupt is
+	 * re-enabled when polling is done.
+	 */
+	if (napi_schedule_prep(&adapter->napi)) {
+		adapter->total_tx_bytes = 0;
+		adapter->total_tx_packets = 0;
+		adapter->total_rx_bytes = 0;
+		adapter->total_rx_packets = 0;
+		__napi_schedule_irqoff(&adapter->napi);
+	}
 
 	return IRQ_HANDLED;
 }
@@ -1968,6 +1967,8 @@ static irqreturn_t e1000_intr_msix_rx(int __always_unused irq, void *data)
 	}
 
 	if (napi_schedule_prep(&adapter->napi)) {
+		adapter->total_tx_bytes = 0;
+		adapter->total_tx_packets = 0;
 		adapter->total_rx_bytes = 0;
 		adapter->total_rx_packets = 0;
 		__napi_schedule_irqoff(&adapter->napi);
@@ -2683,13 +2684,11 @@ static int e1000e_poll(struct napi_struct *napi, int budget)
 						     napi);
 	struct e1000_hw *hw = &adapter->hw;
 	struct net_device *poll_dev = adapter->netdev;
-	int tx_cleaned = 1, work_done = 0;
+	int tx_cleaned, work_done = 0;
 
 	adapter = netdev_priv(poll_dev);
 
-	if (!adapter->msix_entries ||
-	    (adapter->rx_ring->ims_val & adapter->tx_ring->ims_val))
-		tx_cleaned = e1000_clean_tx_irq(adapter->tx_ring);
+	tx_cleaned = e1000_clean_tx_irq(adapter->tx_ring);
 
 	adapter->clean_rx(adapter->rx_ring, &work_done, budget);
 
@@ -2704,7 +2703,8 @@ static int e1000e_poll(struct napi_struct *napi, int budget)
 			e1000_set_itr(adapter);
 		if (!test_bit(__E1000_DOWN, &adapter->state)) {
 			if (adapter->msix_entries)
-				ew32(IMS, adapter->rx_ring->ims_val);
+				ew32(IMS, adapter->rx_ring->ims_val |
+					  adapter->tx_ring->ims_val);
 			else
 				e1000_irq_enable(adapter);
 		}
-- 
2.56.1

