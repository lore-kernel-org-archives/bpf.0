Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417052;
	b=vo22ueHAW2YkGuYAIF0pqHIvVLbILgpbzezYNFoxgU39aJ3FFOc38pqHyYV4kcQN3hCr
	 kfOwavaWAOoYLmBui0Gpi5h4AF899mrEeGoWscVKo8m/mMdckTOsKTdiD6Q4YRD4agrpp
	 Hkkj3FU0aFtY8G91dNDtgSg38pwOIESFyFAdfdL1RvS9PVi4Bubn5sS08gkSCy52SaoSj
	 Ko3kj5BWX7WHKe1+DWhsOb9o1ct3BznSs8a8+bf1grppS+K5mjaiWLsFfrtlnr6Z4KJcU
	 y7QI2vcqogdpRdXUc0hH/qNn1s2RJtItFEmQvwjo+YNJOcI/BbHpBZXP2hFl7mf90/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1nHvncONeo3rHd30Yga2WFzz0P9+1lXsPxXCu+wHu3M=;
	b=a4V9LgCQO8R5/c8QVxckMpLZp2b130W8RH0oHea8igitJsBtdtaFlTnvXmsEozLQHSlE
	 jBg55wP9sK4d7DQGVYHLzbCwd5Ug5amAO+iqhkvo0TwLnHOQfnzW3KdhnSTz4LSb1GBK8
	 jrTxZARu1n7UEEdouw2Tdc/hMgO+jJHmJcXAMlA3ea3eSgydP5RV0LXvCSSbRZETRzzAW
	 FLC4oWEYpoE0YhxWiUW1c7YpfBv76L9VDgDXsJIHcmD2eRC4yeu7rAKLuDBkBFAyNss6x
	 Ok5a4UF5Cia3laFjqwJLlI0Ex/3qFHlbC4IDN5LGj5I5J9ahsUWwjRsQ6g+LGQiN2UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ErH8c+nr;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B6B606A68A
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 20:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B6B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ErH8c+nr
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48dee593f18so1389744f8f.3
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 12:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796417051; x=1797021851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1nHvncONeo3rHd30Yga2WFzz0P9+1lXsPxXCu+wHu3M=;
        b=ErH8c+nrhUrXJyTDDqOOdxZcZhNeHZzyuW+UhE71PRsaGK53+1hlUZ6sMlMmeuYkos
         dmVEnWjlR0dzpwtjaEIzCCDy9p39VO8SbpK/03TmmjpwcwThT9SfFyMBNi7SZ4UykqiA
         q7a2Z3GyGXDKUOxRcmk0LNu1PJ5/qV+5PWfwlAUKa1UhDwtOXkn0Q/8H3qFP7i/4YgT5
         gAuNAU8dLxFv/HBOYvX04VyTQxCFSeNN6Zbx3yT+lqKirbijwUKvKjOVOSlKIPDGrwxV
         dajINZU/Sv4B4vN9EEo8I6JpeuDiKY0gdfms75hMBayvijHfGqa1VASlJEFAnZYZm9w1
         I+hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417051; x=1797021851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1nHvncONeo3rHd30Yga2WFzz0P9+1lXsPxXCu+wHu3M=;
        b=nSta3HDI0gfmhkKnMJz0hK95yZ15aUwlLHZNqMVEUdULymVjY2VaqQ938Al4arACR2
         4EeDWoPS5QSaE/CfpAkhuwJPpp0/rZ1PqBObVfaydf+0CM3ILmsBNkHrch+MOgmuT4FZ
         f3u/ThJQzfZ0lKylnMdjr+0nLg650PXh13HRcY7KpMfP6ly5u0RkRNFU49p8S77hmd/0
         VIDhhHKSFKml7hREjV/wnK5s5jFKVnudQEtfRIIOGprSA6aWa4qrf/uDCvR3LnMkCk02
         CkYhhkrzu2WfH0kuA36XYZdKKhPUqxadrc9ojAzAU4NjBx6PdN4mLFCsulvlkZQbAVuN
         jyiw==
X-Forwarded-Encrypted: i=1; AL+hErEAsV1L5IpNqg2cxQ5K2BthGpr5W/9cIuArvApj40QV+Vvequu+wPsdN4t4vW6BKmGjkDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYy5HY38ePfqbXsrPLfQqnT5K1nQG02z57+k7pPG2lF8SvQBDP
	UA2cI3nmlC56g9I51e8NFwLx/RsaVAcVHTrcp1b+CyLuoOs4IhtMGjB/
X-Gm-Gg: AZFdTZdhpTnq3I++eTFB1xbvGhtgbdkq5c3zAnzJgmcz6y4XRoq6h2w/i75zss+NTL0
	S8WUV9Y6LUvi3AcdR0IIjGa30LCbLe1n6ys/FwxUbv6EMk6VOzEy4lMFyRoJ9Ph6oYfo2gb6fLJ
	Na2Cy0Ac/gWh5i6BtJ9GBsr1h628jF8XeHDJ6RNxkR3PbfKRtt0uV8LhWjDtaf7WadKZaLxoTot
	yzX5ZKJcWlHODOzdUy+baLc/nKOIvl3O8BOZqsq7AmTO8Byhyu84BW9Yj0G3CspOaNvV62e3QBw
	5KfUit44XWMFCSLjcsacDgSUVydAqyrLIQKvg9tod3G1PngAjZlSYhhQ91DgfDJg+FBHy6S7vzN
	E1HitutV2YYHguUSsteMioK55g9SBcK/s1W6ZuosDUq0u1Alw36WX1ZLPLXikum47aqCz1N444T
	fAsqBpl4JW1sQw8VeZ6j504VYPLSjcElLg1TmefHt/77l+unwnFl41YbuF4/aqehLO8/SJAsizE
	6dNid+L/WWeU1Qdabkw3AsdxXE6lIU4jJ/oEAwdc+CFBy4ionWzalYHfOKLx04sW5bZuJjBRedJ
	dEKdNgitQA5DG5OVVZv+K12obhnoefGFY09mMTYHo033
X-Received: by 2002:a05:6000:4510:b0:48b:118e:7454 with SMTP id ffacd0b85a97d-4d1ea4b34e5mr4004167f8f.31.1796417050770;
        Fri, 04 Dec 2026 12:44:10 -0800 (PST)
Received: from turbo.teknoraver.net ([195.182.211.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm7851524f8f.41.2026.12.04.12.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:44:10 -0800 (PST)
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
Subject: [PATCH net-next v5 2/6] e1000e: disable NAPI when bringing the interface down
Date: Fri,  4 Dec 2026 21:43:56 +0100
Message-ID: <20261204204400.87468-3-technoboy85@gmail.com>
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

e1000e_down() only synchronizes with a running NAPI poll, leaving NAPI
enabled, and NAPI is only disabled in e1000e_close().

A page_pool tied to a NAPI instance can only be destroyed when the NAPI
is disabled, as there must be no concurrent users of the pool's direct
recycling cache. This is needed to allocate the Rx buffers from a
page_pool which is created and destroyed when the interface is brought
up and down, e.g. on MTU changes.

Disable NAPI in e1000e_down() and enable it in e1000e_up(), as most
drivers do. e1000e_close() no longer needs to disable it, as when the
device is present it calls e1000e_down(), and when it is not present it
was already brought down when it was detached.

Signed-off-by: Matteo Croce <technoboy85@gmail.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 996bd6f5fa83..4badd502f3ce 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -4257,6 +4257,8 @@ void e1000e_up(struct e1000_adapter *adapter)
 
 	clear_bit(__E1000_DOWN, &adapter->state);
 
+	napi_enable(&adapter->napi);
+
 	if (adapter->msix_entries)
 		e1000_configure_msix(adapter);
 	e1000_irq_enable(adapter);
@@ -4329,7 +4331,7 @@ void e1000e_down(struct e1000_adapter *adapter, bool reset)
 
 	e1000_irq_disable(adapter);
 
-	napi_synchronize(&adapter->napi);
+	napi_disable(&adapter->napi);
 
 	timer_delete_sync(&adapter->watchdog_timer);
 	timer_delete_sync(&adapter->phy_info_timer);
@@ -4774,6 +4776,9 @@ int e1000e_close(struct net_device *netdev)
 
 	pm_runtime_get_sync(&pdev->dev);
 
+	/* A device which is not present was already brought down, and its
+	 * NAPI disabled, when it was detached.
+	 */
 	if (netif_device_present(netdev)) {
 		e1000e_down(adapter, true);
 		e1000_free_irq(adapter);
@@ -4784,7 +4789,6 @@ int e1000e_close(struct net_device *netdev)
 
 	netif_queue_set_napi(netdev, 0, NETDEV_QUEUE_TYPE_RX, NULL);
 	netif_queue_set_napi(netdev, 0, NETDEV_QUEUE_TYPE_TX, NULL);
-	napi_disable(&adapter->napi);
 
 	e1000e_free_tx_resources(adapter->tx_ring);
 	e1000e_free_rx_resources(adapter->rx_ring);
-- 
2.56.1

