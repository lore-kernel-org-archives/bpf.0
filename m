Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094909;
	b=3SLAaIRVcVSzyE2IoA6t+/+pWB57v2tdiuXsV8rKjpGXBizejK7GO/wUYn/k08KbiOkB
	 uRM5BGdvdILUphrOnSNwoaCWGmHRuNRNxJ+ZZgR2Jz3U+FXrceEeyHlA14sKmlwZao+ey
	 12xKhujRxXqO9hZMUI8192sqySbjaXukYugzN7/HCntF+TawPwZkdXzRlVujnB2KJoFa+
	 XpJvbmhRyPU2KSJtCAUfB+0k4SykCDqWYx2T9AKJsfk5x/ATzQc04bX1/PtpULc6kwdC1
	 QOGw2nrV12HH3a+Du16my1L5RlfthRlS/wJnyAmkKNbjCEw2RBubVvYRW5fTz5GUp+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=dwclfH48U1oNVyndud9H5sGKFqZqeODBaJskrQRohUU=;
	b=F8hsWuU7lYFazuOpbW6j0RvWA8fMKPZrXUIGR9jBDcvLira95fjqcVrQFn42YIZ0Lnq+
	 JVRaGpg01jBep32MfjqqQL95aIS54wcJIl/L/RfgU8MnFqr4bjrHg+Vuncclp4UjW1i2V
	 q94qI9iEWLC2o5L4Qwi5TT7rgAz2sclJiGyI/zBx2IZLAvgRcPIw/igqWQeLe8ZOnbm3v
	 b4GT83W7kr2f2XYLlssNQjPO4L9dSH8WyVE8WIBuWK6i8RaShwQikRVQVXch6HlSBVEO/
	 7w9TvjdbAjCxCVam8haaF3UxkGWkQ+F3sV665maFsm/zz7nJLOfaFarO2sIj37GrSqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSxKZKAj;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96697606A327
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 03:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96697606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSxKZKAj
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so5442870a12.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 19:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796094908; x=1796699708; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dwclfH48U1oNVyndud9H5sGKFqZqeODBaJskrQRohUU=;
        b=SSxKZKAjofnPrajbNm0musGhKfe29qIv1Xrt/7zDQMUe+SrKjaZnHDmh/T/XxDKxWC
         WsrxlrlTw5+pySfAMJgMiVVeMtgANhYHaGiExppkflqJlfxOoZcvzXzHL1ONWBqQe5w5
         SSBa5lumkj9fLveaUD6FFCJbHBXjcox55gWHGdNOI0XpeWwsJN9Am8CD1vgzkmZKHaY/
         pBNjz1+7moPKi2Z3edhvNraKKsEbmLUykPLZUE5jhEZhQOpZTtrsu18BnApidPRHWf/X
         3X+z/M9mE/MrC87OWZUXowxmkDzbJ0q5leWj72wDgUtyUdQdMHqMrMl6py2cn7lU8oK1
         hcFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094908; x=1796699708;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwclfH48U1oNVyndud9H5sGKFqZqeODBaJskrQRohUU=;
        b=J60rRZMWK7gzX1tfKLnxTzHSks0GAl2xJO7jE2uFiJxiKZQC47gEfvgfc1Wdjdm34p
         nYxYj8+I+6Y2OVCZL83r2sCnUh+gacgUis5tUwVF/SMEgKAmcEUcbUS3cZ1Fh3+TMCdT
         kCFZEpW1guhXVJ/2CZfPcuFWEPTtVuoWdut7zy6xU7cbXr6Khds3N7wwu8FZtkNs32HQ
         qMHKUgbLIfErRtqPjdqZKJAV7IEft5QzPgTukE8pFnhAwamq6dPLQenrOweXsq/Wzd0s
         l0TW5lEx9CyPwwr288LgfBbABHWgLtF8k75eWHFzoqoK9/xowtySJu2qC9TXYxGRpbiv
         oGNg==
X-Forwarded-Encrypted: i=1; AL+hErFDo8pMjp5Mwo52kZATKt1AWDuXFGVH+0lehaBRCqROFxnSuoNFaWA1+Ifbl4n4pU6knMg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jY74rs1GOhQ6ErXVusmcxC6D/OQ6gkMuoWeFfwN4xKLaxv7g9
	Fl3C/tZnzTNmTmo/eUp7Z2GfzPFJUwIMkJVGeGTYwDg1dO07pp6MGFYs
X-Gm-Gg: AZFdTZdphYJyPCXNf2E9xQdhSxFkit0DFszqhMO3SozSRdsNV/5H4INOBTw+2LJhX6W
	UJ2aROJG40UYYFYooBacGruS/3bMASKQndgAwvNsVkpc9DnAe9aEeIbU9S/TQ+dfYyfeQXYPz6x
	P7n0Rd+RX9Qdc0dup6AaVR4adTN51vxnfkJpXxQAI+mqVFsDYa0K6Kzl2KjwHdsvgmYqmP/+iL0
	9Z9tSxkXmDQHOEPf8uTDM2KoKArNNHQj/qjzVcq8beQfhaHhipnyFxtq3XEvQwjPCLRuprDzCGX
	te+3Ez/qGWV9x2UIMi8a46sS7TFPkb8FC+XMMsH0Dcq0Ss5fBKLLfwtajwCL84VNimJmgt7j6K9
	ku3W6mLlEbkEMmLhcTu9/inwI+06W92wV3eQEdLfhVM8F7tfFvLwsAYZgdDcDlVWcKVteZlFVYt
	nsuNcEVSRZt0q6mneNNmm51C6naBYm/h7MYVm7xosHo1G9KQcxJzWM2rr/tON7qXN7grdC58Mjz
	hkprPFQkJrfIlLQcm15gSQg+HdKy5+8js+MGcgFVtQ/DRkbH7RQWB39yVTuRNypH1Xzj+20uvAw
	vJKGymykMM+1bqRkRhMs8JY6pvugEUg+YBTSGXuhTFORX+Z9enpC6dbDiauDprLaMLtPurKy6fA
	VpsdDJYPLeIPrq+KH4ISdfFUvJYhsR/LQAw==
X-Received: by 2002:a17:90b:57c4:b0:3b0:9cc6:62ba with SMTP id 98e67ed59e1d1-3b41caead33mr35817456a91.38.1796094907723;
        Mon, 30 Nov 2026 19:15:07 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b828ab9sm21558065a91.2.2026.11.30.19.15.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:15:07 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 03:15:06 +0000
Message-Id: <DN92I9DOA37V.E50EY1A57O2O@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, "Eric Dumazet"
 <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>, "Martin KaFai Lau"
 <kafai@fb.com>, "Daniel Borkmann" <daniel@iogearbox.net>, "Joe Stringer"
 <joe@wand.net.nz>, "Kuniyuki Iwashima" <kuniyu@google.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: orphan unsafe prefetched sockets in
 skb_do_redirect
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
In-Reply-To: <20261130182424.2879469-1-razor@blackwall.org>
References: <20261130182424.2879469-1-razor@blackwall.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 10:24 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> +	sk = skb->sk;
> +	if (!skb_at_tc_ingress(skb) || flags != BPF_F_INGRESS ||
> +	    !net_eq(sock_net(sk), dev_net(dev)) || !sk_fullsock(sk) ||
> +	    !sk_is_refcounted(sk))
> +		skb_orphan(skb);

Can we orphan every prefetched socket instead?
tcf_bpf_act() does that for every verdict but TC_ACT_OK.

diff --git a/net/core/filter.c b/net/core/filter.c
index ea20fd2..1f4641e 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2565,6 +2565,9 @@ int skb_do_redirect(struct sk_buff *skb)
 	ri->flags = 0;
 	if (unlikely(!dev))
 		goto out_drop;
+	/* sk_assign is for local delivery, same as in tcf_bpf_act() */
+	if (skb_sk_is_prefetched(skb))
+		skb_orphan(skb);
 	if (flags & BPF_F_PEER) {
 		dev = skb_get_peer_dev(dev);
 		if (unlikely(!dev ||

Also imo bpf-next is fine for this bug.

pw-bot: cr
