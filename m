Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.74.67.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043148;
	b=dcYlCPGTYvyiIO06+t9Rken10OkSV4wP5+Nl/run3EGHTy9lLE0RYiS6s7LM1A4M6y8h
	 dePNA2jxAxL0wJVRt5SiB2+C2D5THedS5yw2DsBW9wQN3Wl+RYjUbTuhYkiD7l8H0opTA
	 aX+xyqc+OaChi8ov6c8K4KZyf7yS9vSRZaaVo720lNhuLM89cfvRJ1eFb+jXH4NIuXMUM
	 6R+LlbVWIB/U9KrpQVnG8YeSfk9UScWkI7rxNMUYi2aVy/y29ETA99axU/sPpuRRrq+qr
	 mGbtg1Q/RyZpaCs4cPZ433PCKkbcG1YOGCexYJNBVE9zTnPiwrpr59EWROsRKZK3+Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043148;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:DKIM-Signature;
	bh=xhh7nAr/jt+cDu6RG+58l8W5d9HbVdY0V1wY6BVxxjE=;
	b=FQiX6fNidN8uJ93s1j/QnMnTZPWrJ2gy/8lYeF5cbsAZwYglwu+BexJZSs2bHdPjT6TF
	 w2h4V5/BN6togUkNDCp7R9RWZmLukp79UOHObpFjt4hlO6YuJSUCn2alqXrKXl5HkK2Ig
	 VMlh8KrXqFIca1gxHdlVsgQJTE4An3BNXdFp+Bib6DOC/xviDrQmGZNV8ftjEZSvzEerE
	 5M+M6kZV/8y0Xf2Ipan3gwZKpeTCxfFVv7NhweUXyEQ5TLmlNANNLIflnT5//wtmONIME
	 m2Z+6DbwnqT82IBlA7EPx17dnqUHPiGziWv60VhLUhug6/1fS4+223D5L7zBJQ6ESXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=poczta.fm;
	spf=pass smtp.mailfrom=poczta.fm;
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=oPBUBMOc;
	arc=none smtp.remote-ip=217.74.67.75
Received: from smtpo75.interia.pl (smtpo75.interia.pl [217.74.67.75])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12884606A320
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 12:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12884606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=poczta.fm
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poczta.fm
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=oPBUBMOc
Received: from nr200 (unknown [80.68.231.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by poczta.interia.pl (INTERIA.PL) with ESMTPSA;
	Mon, 30 Nov 2026 13:52:14 +0100 (CET)
Date: Mon, 30 Nov 2026 13:52:11 +0100
From: Slawomir Stepien <sst@poczta.fm>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
	hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
	bpf@vger.kernel.org, netdev@vger.kernel.org, jiayuan.chen@linux.dev,
	phx0fer@gmail.com, maciej.fijalkowski@intel.com,
	tianyi@cloudflare.com, tavip@google.com, toke@redhat.com,
	aleksander.lobakin@intel.com, lorenzo@kernel.org,
	lorenzo.bianconi@oss.qualcomm.com, ihor.solodrai@linux.dev,
	andrew+netdev@lunn.ch, willemb@google.com, horms@kernel.org,
	andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com,
	song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
	memxor@gmail.com, emil@etsalapatis.com, shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v9 4/6] veth: use the page_pool mem type when running
 XDP on an skb
Message-ID: <aw1xezaRA0Mns_aP@nr200>
References: <20261127100132.1977890-5-sst@poczta.fm>
 <179586023747.3135.10147454988994351806@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179586023747.3135.10147454988994351806@kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=poczta.fm; s=dk;
	t=1796043138; bh=xhh7nAr/jt+cDu6RG+58l8W5d9HbVdY0V1wY6BVxxjE=;
	h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	b=oPBUBMOcwbG0FjD1zQT4hIZET38v8iW+9hv+lPEXT3Lj8F5D0C/OPNv8t5xJgxODG
	 Ec/IYg5aWNBM6y0aNUH/1QPOXC/yLPA3fkrwepYM83Zig23dpyfuSozy6epAeaAMju
	 3khhNQlvZcmZ7u4J7KQ5GVGY4B9uE2KzUc4GNXe0=

On lis 28, 2026 10:03, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] In drivers/net/veth.c, veth_convert_skb_to_xdp_buff() now
>   always sets rxq->mem.type = MEM_TYPE_PAGE_POOL.

This is true, but with this condition:

> Take an skb that is unshared and unlocked, has enough headroom, and has
> nr_frags > 0 but data_len == 0 (all frags are zero-length). It skips
> skb_pp_cow_data() and keeps its original frag pages, which are not
> page_pool pages. It still gets XDP_FLAGS_HAS_FRAGS and runs with
> MEM_TYPE_PAGE_POOL.

I wonder how possible is this anyway?

I guess an easy prevention for this case, would be to also check for nr_frags in here:

        if (skb_shared(skb) || skb_head_is_locked(skb) ||
-           skb_is_nonlinear(skb) ||
+           skb_is_nonlinear(skb) || skb_shinfo(skb)->nr_frags ||
            skb_headroom(skb) < XDP_PACKET_HEADROOM) {
                if (skb_pp_cow_data(rq->page_pool, pskb, XDP_PACKET_HEADROOM))
                        goto drop;
                skb = *pskb;
        }

With this, the frags will not be copied when data_len == 0, so the output skb would have nr_frags ==
0, so the flag would not be set.

-- 
Slawomir Stepien
