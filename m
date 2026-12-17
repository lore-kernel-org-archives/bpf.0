Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533021;
	b=JmD+su5PQNxt6Faqp9iInW7tZz8WvIFvCl14LG5rDar6UzzqM+vSUU0Y232WbYoU0GcQ
	 j7feR3TnFNzh+SPymTm4CPp1PW94CxnID5F/HJjw4yQ4MZHwmUCOZ25zk7DyY/iQAUm2T
	 7l3ssn3Rcf1rOnjnsYDhNB0HoW2Okyee1wKBpKNxzl4itbqUV7Scz/IFAWvLOdD2s0HHC
	 zO6VjejzExjqRGSoec19dsHmSGZU11G5rqmqJpzbTVCHJmDaqZOa07H7JznaixILC8Dgq
	 dLuYYXLBcj4xURLA/PMKbQQWaOXv6jPPoF85kdakxtU9Mr4YwDY8/jjylFNH6VjGrLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sFOjUDLOudymWK6gq5eALp1LTDu4nNG0BmfxhQTuYhA=;
	b=wZQ99B8QculjCsph1FJTKPb36sVUg0kcIHrKJ6TuB+VwmBJ8b4xBHXwg4sueK9aXESCj
	 T1y+fJ5HF05AlUhyY1EC2bH34XVOF6rrOzSQoylrGgAX2daX1h3JzmpREjFJRWLdhgxI5
	 08wQFpvGDsCHSP07rubEjT5a3hHI8Dx4FnljZUz8L9pfZKDBFtgMZ+F3XjkCVtYcaggjl
	 EDdJ1NA1goPGIi0XksycT36eM1+cyrHDpfzH+jKtS3Dj2ZH7qY9xgEVLDLGkI4m+bdyRc
	 1yrSnxDTAdhM2opjGO3w63kRDsN7+XI0AYSxuippDgIzK5SYNv2W7wMM32gofbgxGkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=RNIHXFGI;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FF4606A333
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87FF4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=RNIHXFGI
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f0bb67c65eso878503b3a.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533021; x=1798137821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sFOjUDLOudymWK6gq5eALp1LTDu4nNG0BmfxhQTuYhA=;
        b=RNIHXFGIruF/1md/7e4Qc1IL8wYp09bzd7pu2893OfAvfRSFKpwqHiQ6zl93Utz6lW
         QdH/EAneh/z8d911hf9S1OfUDJRoRyp4fF0pPTyE7gPMiazg3iWKZz4VVSve3T9Zq1zu
         2yDUvUdYsMaR/ClotnUrP5qkCR0z/OXVd5uzZbgmmHHmV2GYDpJKnE7Gr9cvjavc52ps
         PGOH1tbITlhF00hlfNt685g2iQHt2RXaKFMOYxrriCQhjqSOR4/ubW3nYw/BcsXV/B3k
         qpiMpcfAMwIT0E4du0PMIK6cpcDoeTKklMULa0WD9cB6OnMhu5guUSSWyRns8IISiwzk
         luwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533021; x=1798137821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sFOjUDLOudymWK6gq5eALp1LTDu4nNG0BmfxhQTuYhA=;
        b=VHlUGZRBRfsqsntLgaAQuVdtKVwVPj0BplVl9gEiLOOuwo2CEh1d8VdxwVAt8EzKmp
         fxkzICIa0t/cy8xHf8S/o3xdtKTvkYHRpIdTgGj8b17tguihlJNJtED1JuJJToZh6P11
         Vn4Zhi6iPqxKeAYwa54qnNHGh5rGUU1FWJhLicrGBHYBvmbD4Tv4ZMLl4B6OuLevHbA8
         ed9ym6mvfVW7giS1JLpJdFCQkZ8N4i5ME0IE1U8qlSQ+XpRkgPH/3Rz9Rk+vw7LfIEP+
         OsFRzVPvr1nPZj0H5ntQJf0CN6xdGiG/HmggSD7w2SHJPySmkgfvqCJWjxwdHm1SCdYo
         GrgA==
X-Gm-Message-State: AB4q+uFyhWRMhq0Oc9YzT73rjPAy9FyZoiDMcIztMJcud+V7GGb56K06
	zAhDPshQd28INt32qoV6ROly1v5qSySvQicS++T5ag+96/4FYjWMM02FpjZ/ff5QQCM=
X-Gm-Gg: AZFdTZeDAqqqXwBBbA5aXyQ6f6VWOKFopdtPuAvkRQDIqIYNbTdzPkkUiv+UwFJhXDn
	PqQunCK384SkqnPTchSLBaL/g28K9ZWXHrYvZn6ZLtojnDxMjk6EG23wXlGg+NuZfmhfm0VDcEX
	5mxIIfMzZvhx4wXHsRB/v7Hi0wfPIaRjRBNo9NUd3cBcbhARIkNOtaNfPU+43c1YSTP1ioXXt6+
	IUxnaLxEZX2isdJVSIOXJ14Wm92I5AlpuqOJuD0M0NdvPRyCGZ61SGfmouT2hVYod5XP+1KfqKJ
	5M1+A1H96VCxvyLMu34nCl5shLX7/J8vbQofzCCqOT96rw2GYl/h4pZvGV3s+JVATD+Ws55gljy
	xzcJXz6/Mr22mACTZsPcApCScuFXo4sngcfNrVdDKxTkCLv+0vRxysThrVHyZMU7vRjGSiDMNO1
	3RHEt5OljYLnpwpFnkK6lHNIk70qRY5tTfQ8Wl7nE21zZkd/mk3EHhElL6FGQ1rME3SVI/rQvIY
	6fWPDTS8Ra+Frwn5SlvnXhK0U0Aq/EJOAYnwpqI1rCA3t0JKWul3UlJUm4X8TZVlyzQSwmd2fif
	sjtbVh38jPHHIGrp4D4ziUmIhrc3LbtBPfl0tmDI2NFO8ac+UEjhVKHbxjoyw9syIw3a2LOciwJ
	SeAspETqsI3ai
X-Received: by 2002:a17:90b:540c:b0:3b9:7cd0:2ec4 with SMTP id 98e67ed59e1d1-3b97cd03645mr1379499a91.23.1797533020897;
        Thu, 17 Dec 2026 10:43:40 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:40 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 1/9] i40e: fix double free when mapping an XDP frame fails
Date: Thu, 17 Dec 2026 11:43:18 -0700
Message-ID: <20261217184316.28888-12-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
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

If DMA mapping fails, i40e_xmit_xdp_ring() leaves tx_head->xdpf set, but
the caller frees the frame. It is freed again when the ring is cleaned,
or when AF_XDP Tx reuses the slot. Clear the pointer.

Compile-tested only.

Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index 7f68adb5109b..ce56fb32bcb9 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -3858,6 +3858,8 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 		index--;
 	}
 
+	tx_head->xdpf = NULL;
+
 	return I40E_XDP_CONSUMED;
 }
 
-- 
2.47.3

