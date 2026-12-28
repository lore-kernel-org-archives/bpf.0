Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445418;
	b=0q5jJSR6oHqAkcVO2ZO9iZ5xzZd9CRNdzDmU1A0YRc8Zw4nluE6DHmEJNQx4LeGSa6Hj
	 6Em6t7ZpuLH30ta8glrUsnJmyPbStjibsx97sBB+zlSeeVqHYuZHn+/PykMgWmpCUouAI
	 h98MJFoBSgCsOyeCs0LaRIsQqNhb33K56v0pWeABoP/+yuyRqpeDNApJO/uR9UczJ84SH
	 N9DgQatNdh3mZpMCD1ftkwkugwvG2qm3Oy/E3v2/Lt1qXOpTJYEEWBJI8GA84kzE74/7Q
	 1X+b8k5whJd0XVDN1/aDyXxxt70ZVcX3/G+ecdAphIXbsd9tUcQsGL/6gsfb0bx8d8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jXi/hA6uk5tip7ZXfrAmePzPBSa4KTO7RL2ccqufDxk=;
	b=f2PwLQf2PDQiKBZ/sPWXIpoMAjaMNyKiVylQ+8MdMF4ZYZkDudiElZNAusJp4TY/J3jY
	 o6//sWMWl/Sg4hFP1vtgIZTlqgBE9HGHS0q3kX21aj96ruNIvA3tBYeF/2lnxDLRUrVlM
	 DqU4ylFcU+HM67Y3mSxZq2oETupPh1GSj+l1o1gsb7zvy9oPCfRTwJ9riQiT5WAZV6MqN
	 PGnOmdCQ93QOGYXOxLDq/PhjZGo8dUX1Hqs/FH3IiNOD/cYSR3x9yPDiW7s+Vm5OUhRML
	 lz6f7WRAu5nm7EgRyU7yUlzOCAeM/OD8/X6TsK2q8wxtcRX6ENk5zpiR8TnlN6/77JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+QlpAuO;
	arc=none smtp.remote-ip=74.125.227.194
Received: from mail-pi2-f2.google.com (mail-pi2-f2.google.com [74.125.227.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F53E606A682
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 08:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F53E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+QlpAuO
Received: by mail-pi2-f2.google.com with SMTP id 41be03b00d2f7-ce465f05a2aso820364a12.0
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 00:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445417; x=1799050217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jXi/hA6uk5tip7ZXfrAmePzPBSa4KTO7RL2ccqufDxk=;
        b=t+QlpAuOmzzvJz7B8oQSkqAaDIBiX2YZtE1KJaFiaEB3TqVfO0iqPU0p34IfyBlnyh
         DcsCOHzONh8351ErK1G+0YY7LW2yb8omvmbQ4mUqD4+17W/eiD35EX9Tzk2GACite96C
         gs23/6yjYmtKMqKKJx7KoRdhV4dG2DXMH5jZvPmINTaDUAzhVc1Z2oCoVCi3ernRpct2
         gEFYOsOkIiIafnulOC1CzglQjdEVRMgdF69YEdGN/mg8UfoJNH2ZQh0iCIJnVVGQ95mn
         VE+TIRm0mJMAhFHMOJZ5DMv1OMrO8yQFB4dUHeaMcyikiVODvrW/VW3yzJXudo6Ji/aN
         yOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445417; x=1799050217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXi/hA6uk5tip7ZXfrAmePzPBSa4KTO7RL2ccqufDxk=;
        b=ELKirrZpJ9aMCx2rtpUvnxOYENBJ2yKDtHSS8TzqcuKOvc7u20Qla8TnIKbQ4bahWm
         kx8AvWxKHWoY6UHaV9WUd71o1kRRlx5ygICq4ff5G5JZ2mjtGVTNVkiORL9r6yaQ901c
         Gfsj4uo9bYGvhD3S6voMD99eeBdWy8erDJSIG1Imj1cn/Fs5cZPy3GWicJRbVkggYk6Y
         EXrJBhWUkCtMZm1kGkeB+T2ELOyb89tNxHJo66OqwyCpeL3yWMfoC+MsQg/vbHCMfD3o
         SHaLlpOP97Tgwa6nLk3A58N/T+ssfLWWq2s/kqBHHNvz63JofnJSjGSScuoglwXPcoaz
         a4gA==
X-Forwarded-Encrypted: i=1; AL+hErH/ryo3SSF5A6WETsTfRNiJhdGOSppO7c2+JqHBuXqnYU2y7zw+vFxbjAgjiOD5UPat7x8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYfZ92LPxPL9e2Rgg+W8MSRONkpacT4HWtToT3FCAqkt/RMbrT
	NwjK/daGsgV6EONOjfbrTG9Mm0yBmRNNuTOO+3pDX5UZDVZ9kNjQXf2R
X-Gm-Gg: AZFdTZelgLoMawHDfNYjlIMghp38pwLWTdeCC5ADFdizJZHoj2QBD3DK/tkstQyLjxF
	xdZpZS13MApl//C6wat8Jb7yAce4N3inKtV59VtSg3GYUul0NwyMTqBJinx8JpNY7Eu70y9UXY9
	DJwtYl3nRMYUNnZHpz4tjL3lgG7C1H2ijyXTI3hLtx8aafvriiuLyZ3Bs22pdwgY/dXYLP/Vndl
	T9g/h3l3VLhD+yMsaHtL4DIJKqTUd9lr3SX2T7S9KDRlo6pJNIPWpEKqNl/5YorM4fWRVIdcXtB
	1LMgAxrIA/I1eO2WZPlUblBWspdmvc3c/MHch+PL+KDwuXT64uGYh4/LZA8tuXsjRQo8I9WzvDJ
	/BDq+DV5cQ2HKek4M4g0qisGH8yoHKWkqJ1I5p0JGOzByEYIsZcm4GiXVPvEqoF41zlXBOAixx7
	c6fse8yx9xGyN20FI1cD9eaxxOsMqxKPBujh2xbGW0Egl+RVQ/8EyKXQ6ugt8BYFh2x2+s8F+XQ
	5jpyeekxYF0UYnU66MqDzMj71CtDpyehRQK6YWA4G8sS25QgkVCimfFF0MvVqQg9xpIk2AP+6Zt
	IDCTcj/gwcRtN2VD2jJV7O51a/fzq0pJqAJ0e0/Y0nqf4OfCZiSVztz4LdE=
X-Received: by 2002:a05:6a00:1709:b0:8e0:2018:145a with SMTP id d2e1a72fcca58-8f274e070eemr14490238b3a.40.1798445416908;
        Mon, 28 Dec 2026 00:10:16 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm19529339b3a.30.2026.12.28.00.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:10:16 -0800 (PST)
From: l1za0.sec@gmail.com
To: joshwash@google.com,
	hramamurthy@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	martin.lau@linux.dev,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev
Cc: jordanrhee@google.com,
	nktgrg@google.com,
	maolson@google.com,
	eddiephillips@google.com,
	kees@kernel.org,
	jeroendb@google.com,
	pkaligineedi@google.com,
	willemb@google.com,
	liuhangbin@gmail.com,
	toke@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] gve: free converted XDP frame when DQO XDP_TX fails
Date: Mon, 28 Dec 2026 16:09:25 +0800
Message-Id: <20261228080926.1415359-3-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261228080926.1415359-1-l1za0.sec@gmail.com>
References: <20261228080926.1415359-1-l1za0.sec@gmail.com>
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

From: Haocheng Yu <l1za0.sec@gmail.com>

For a zero-copy DQO queue, xdp_convert_buff_to_frame() allocates a new
PAGE_ORDER0 page, copies the packet into it and releases the original
XSK buffer. gve_xdp_tx_dqo() then passes this new xdp_frame to
gve_xdp_xmit_one_dqo(). If the XDP TX ring has no free slot, or a
pending packet or DMA mapping cannot be obtained, the transmit returns
an error without taking ownership of the frame. gve_xsk_done_dqo()
only records the error, so the copied page is leaked.

Return the converted frame with xdp_return_frame() when transmission
fails on a zero-copy queue. On a non-zero-copy queue the xdp_frame is
stored in the receive buffer, which gve_xdp_done_dqo() already frees on
the error path, so it must not be returned here.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index 349b42d60..b566a2e72 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -669,6 +669,9 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	if (unlikely(err) && rx->xsk_pool)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
-- 
2.51.0

