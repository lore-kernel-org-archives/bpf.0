Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625811;
	b=IIFV3Jsy6BNn6/z/u5HxNbmXlavZgilU65fggJ4FpdZmyjSvYSrFxL5fSkAJUlt8pfEU
	 a6GiNTEED3iUDv74+PYT+BRpcgjEIMZCsZyn9HirelSRl1bQetlycxHSE+nuFDJWCIwU3
	 SpcMBPkJu3nU2SgtxRRZ4MageyVk6/hJrkZLAAgQwkPlz3lkorxr8oHg0kzNzqFEfx+Wf
	 7zsMDDP6Hfu6KzF6AJIqnow2+Bcdgo4PWhTwFlKk1bOEknWWUBp0QSM8RbwHeOtjYvekP
	 RGorlQa8FDkCA0FQCzDnDj4luppxnnsUuZarX0WhLhwxULNG7k6FpUIXMseLSrtNptg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SxkJ+/Iz6XM3KxB7kTwwJUL+h2ixxOrwyrj9bRR7mQk=;
	b=MrtOLAB2HXitvaFaw5vMo7rjYI8miqHfRlMx3n+ZaUtewbwkRaef6qB8BVUt6cSnj04h
	 e4umXC8kJaJo+q1+wJOqld578mD6fDXKcRkn+Nda/iSKSV7gmnB8WCEU0nHDy5BRKKoJe
	 gWOL+qGRN7WzD7MZyTOIFqXuNQZ1IMVEGVDdtUbUnXoMX36F09iPUYSSVadcoNjPaXHVA
	 eV2JyaWPSGtIy9GCGGxIqh+cusbY0wtOSX7AE6U03l6DZmuPt0+Xo7H5jeHbTYQcINBCE
	 smYGtJr6q1UrWVw/4fGVCU0Xue7x1IUFJyFKL70tcw8ftCwp6mHGn5xoL5ae1U0tVPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=dDA+ZMjs;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA2E606A681
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:30:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA2E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=dDA+ZMjs
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f05bc71e01so14139865ad.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 12:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625810; x=1798230610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SxkJ+/Iz6XM3KxB7kTwwJUL+h2ixxOrwyrj9bRR7mQk=;
        b=dDA+ZMjsK8pSOQlnkyiRAEpftalvUcHqRArqBhV2i6XGFxVhFiWsXYXNzJX1BjfFYI
         ZpLwUC09JmtCIcc/+d1ZtjqCNMeq86PEQ29f7HQP6Hq1J4FAY83C9lweJB3K00FM0o3n
         edMplxbGIDFt2dL6BZd0eE+ginj9MKB6e9J1tGeqW841QlJ2bMewL7tQShK2D0q3jMuX
         guo/vbuerB3exjEuxS2ibgIHN6eM/6mQ/lO1wvAcm3zzR4F78NhCq3O/voR/lwDg5nCx
         efvtmPulEw+/txRJ/QMwklOhkKbH9Q8iRGk+uuvB1jrbB7IEHPGTMO9CHJokR4hyeNHq
         ylxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625810; x=1798230610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SxkJ+/Iz6XM3KxB7kTwwJUL+h2ixxOrwyrj9bRR7mQk=;
        b=P7Q3ueqSi2A7w7IBXXT6T1WrgwATK8Myob/nV0xe7nWakj9mMlhuTG/KI8kwkFAAjz
         N03uvd0guDbbKtev6tHlGvJqn9w7A3IXHZbMu/+1oiOUVL2u8w04fYfvAjh7oZUXQH4D
         btaGUPSWGWFIiu3wUULVXATGBU+tThZra3sLGkzfCuIh/MP4ucj5lF2AYAN51yWvWBg4
         jY9pe/5K2XPN9Bp+a1rT5GL2Y5A++LQAWfo0gF++B42B6kFhZm1nsvOQIrzs05ys5Pf6
         bGgS7DBsOT+pMsCNJPAIGOaOXsVaMgcQbBktaVD1Q/Yu+rm+1ZjUD3AvOoCc6ITBZbrY
         MWLA==
X-Gm-Message-State: AB4q+uEC2hP66xCbulHB/WqwLnedyC7zJONdHH0Zjue3mR6fa07rQwgO
	TV0boeR46M7d8SwYuVQOExMSLV1TA4wbi+A6XS7UWh7j5k+vjOASnrEH+azXWavtdIE=
X-Gm-Gg: AZFdTZeiMcEsbdqQFGE55SqAUVXmJ0MocNLwqYgleWARKMnhuchpv0C859ih9FQlmwG
	uNJ81b7D0iD0Kg9mIJ+v+QhDvZZh6OdvMrnluYtIuBb0PhqUOSY2PgsYabRefSZzw6B4a2tG0aY
	REv5eUDcezzae+4v8CAv6EEw6pvyRAtaulXxFMkDzU3LG6//yuxTvCMv6CX0gPPJ2Ct4CcLvr1d
	9sEMv33vSF33anqv3qpnkEnu58Lb7CZZHVpDUbrOEca4YJixoEUuP/arT+iThrSdeaBG2WxrTXI
	7uUzznFpPY9iln0MTa5Gri35ou/aB/BPahVneplYezUsCVis2JWbug6jORiHjgjlZRffsu2nzLS
	h/u8hc9n87qd7tKboo9xyFz27RWt0Ir0E6YVFRi3iHXo7uve78BU0abP3JqRDFWxOdqpArzHHop
	+bQLrckpxiCycrWxLKs5LTMnqu/BT4NNMGlmar+tgq3omePt3m/r9OyjdOiTsW9cvyyDxzkxtST
	tNilvhW86Ie6SDlFnVrUko9S2Ar/dxGR+4erRRXHtvd57E6uVjCUf0WKWuBqhk6aTBeTo3YLzTU
	aV+shhz0CnV/ZcE2BltrXhVRATy2YG80RL9eRfXHrAQM63LDNGEZpmRE7h0JbeAa+qxVbcOekaR
	KMwVroJ+XBN+DoEUgbBuECccSPBrtgb13BoE=
X-Received: by 2002:a17:902:f64b:b0:2f1:ac49:7e28 with SMTP id d9443c01a7336-2f548ed3edemr61285885ad.43.1797625810320;
        Fri, 18 Dec 2026 12:30:10 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:09 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Gerhard Engleder <gerhard@engleder-embedded.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jeroen de Borst <jeroendb@google.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Praveen Kaligineedi <pkaligineedi@google.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Meghana Malladi <m-malladi@ti.com>,
	David Carlier <devnexen@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ankit Garg <nktgrg@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 8/9] net: ti: icssg: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:30:02 -0700
Message-ID: <20261218202953.3275-19-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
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

On zero-copy XDP_TX, xdp_convert_buff_to_frame() copies the XSK buff into
a new page and releases the buff. The copy is leaked if the frame can't be
queued. Free it.

Compile-tested only.

Fixes: 7a64bb388df3 ("net: ti: icssg-prueth: Add AF_XDP zero copy for RX")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/ti/icssg/icssg_common.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/ethernet/ti/icssg/icssg_common.c
index 4a7d1a6f470b1..989e85ab6a1fe 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_common.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
@@ -833,6 +833,9 @@ static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, u32 *len
 		__netif_tx_unlock(netif_txq);
 		if (result == ICSSG_XDP_CONSUMED) {
 			ndev->stats.tx_dropped++;
+			/* With zero-copy, xdpf is a copy: free it */
+			if (xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
+				xdp_return_frame(xdpf);
 			goto drop;
 		}
 
-- 
2.47.3

