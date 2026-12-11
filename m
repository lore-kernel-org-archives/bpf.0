Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023901;
	b=BcL5KXEv8RWxGQs0SzJfnZBshcudLt0zb7DtxucJovoyjxWuowZFa6zmQjan1f8Xk7Aq
	 cxilOUPrM/9aY6ycX9d7wtDV0MpsO8NSJgcjl2Unk1tsI5jz4N2y5oXLF/RzDQqRWRdhE
	 J7JXlWA4UDiHE2pIB7Gv6v6xUat3DvH8jxNOc/+0NajrPnkThTbEzj2rhDuarIncmw2CY
	 kbvwe7dKP5Sa8KI7kBPjh42NJV7atYheQY+soL/rNse0okyvQHKc9nV1gAWpqTtuaX7pE
	 dB83VP3+74FkzuOYifNwYc9ISMGf7jN7ocpLO+0nWnd8l0YniwrDu7IcMHsKuLka4eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=phPLCVDrZ3Zb3rXOgcLtraO3VdzTMgVfT/EChHriNK0=;
	b=pQj6fHMdbS1qrYTuUHyKHAV0DHdn7nAvk1rRXuGu/PKu0aVlhhk1VeZek/wrSwShZwnU
	 9gYUrwerFDVNOFHl8WTw47aBA53iJRVeBJKZuiwtWSSY+/ZBFRwqdpCqO+SC6kGTznGAv
	 nIyDq+tY1Os3ruiF1dmV+bvCDku3NZ3RUfRR5iH3ZXfYisXZuyyeh/ZH8aabzs7UV+FwS
	 Ok8f8lF2uvNXOD+5JXixr7d4vlQIbB1EiHNb3Y6tF7DQyP5O4JYKlJt/YSX1Uk8DLRYfc
	 pT79lG57GCWtCHzu8OU7dsAbQ3zyF6uAFmGmCy3zW8nLXHY78ZokHpWaUGDLCT/F7tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yCYz821p;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EDB606A327
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 21:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4EDB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yCYz821p
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-77bf892b496so324629137.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023900; x=1797628700; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=phPLCVDrZ3Zb3rXOgcLtraO3VdzTMgVfT/EChHriNK0=;
        b=yCYz821pCCde8Rtyjmt3K/g8I+JNeT3SEVQ3WMbEdHOLr72Sssq6CT4SvnVUpaPOfo
         Jvxwjm9BX6JC0lCHiy//qZHGvxEUklpQA/iH6xbOYU+fvxyG+c2mAdX1Bia7OYyEGKdj
         t1c04VK6EoX5qgOcYMoGmjTmNyBgHIMDNh1jAxKARX9HUB9psCaxpqmBhrocFIPfu0Zd
         AwduQoN3u79UWpHZAWlWRcJvbNPYl691uxlCdBCmcz1w9lWhINwepdMyoGDQckSglerV
         PyHYrKf3Yft5K0sA536+033uHAETpjrArZMZSRI3qkqEuLZY6qoKg/3g/SdMuP5HFQgp
         52FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023900; x=1797628700;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=phPLCVDrZ3Zb3rXOgcLtraO3VdzTMgVfT/EChHriNK0=;
        b=dwjOvX7cFk3FHMQXiThKUfEPKuWNGGq+jQaC02Bq8Fg/YuaHV8rxFrZI5vITYf2u5d
         UcdcVAHds1w+np7lc0iMGexwj3HwBIE3R3i14X0YOvI6oiWZNvqhDA0Z6umnB1Awx+jT
         H+SLZ3x8hcOzhklVbE5EFsgiGKkHMaQKdJYx9HbIJY7tiQ86upv3MyagVE7R3TIdpaVS
         I4v+ypJpfb1eE1kdDOLW8NFuzApIxNAsLzr79K62RZ8ibTHi+OjQlDbqdlRyBisags+y
         83qKph8sWsxX5mKyr1i5tojyA45Tfm17Xu3BT3y3oPtGmzt5RzNYJaHw44zN4ohUviF7
         I/2Q==
X-Forwarded-Encrypted: i=1; AL+hErGb8uRhNzajk20B7cVYkvWvtX8/GKwWs5SK2tnFB/2BStWpMn97Xxr6dBEn5dJkWpfjsK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuwT+3zfm9xCT4/ykny6gcs1fnLpcskJCww9FFe4BpTDWE4dzX
	r8yYRudJlfxSvx1TeJf+wUdsOWGV7K/bZZJ83fJwtzvErmRGnEWq4Kck
X-Gm-Gg: AZFdTZcs0Dea2t6C1bfJBadw7jDMQaEK28Ra895qBghl2BvWSBpLQfy3BnGfpumIFzg
	2gjA9ffxyRpsDHwNgNv790BgnbdJerZQt6MBWsGBJn02r1n7lngh6iFFrkzCRoLzORxv6kvMmxo
	CJEpH9dAuaBu1WXibw0Dpf7HlS1K4PkBpmgg4LaKnuRhOzdQMvv4CQhNbLMSe0dkfb4pfAWDwGv
	O7pUfliAF7G8d3i61ehRyDUX0smbtzyZKbTeKQ5fNwh6qnUlQNrNjumHPLBoHyD/bWaY27Mcfm7
	Mt+zFC6KTV8w4hsv+3iypBgFyoCS+wAhsdxbxnQUNvse3ntDXRvw4ak8emkOIf2lCB2TGboRWFL
	p627fzagtKszPUcZdDIJCwT+CYANoAifGqZ9rqsWYzPmtpsZBY7kzK8pm3MXlG/TVJ7Hzg3VJhj
	YUcUzdM1y2Zl35CZUmwdBzcc+7EzG5x9SXO6jxuu39iulqKcfGl1HRavvI51yA135foSlmZxbOG
	/+S4KdP2G3R50QEc9SWAhuzM65a4w9cn/rMUnta2DKp5g1F+cDhmL6f2PIjl8qFbBMikQ/+I3PB
	5D2wPbPvoEv9Ee00G1xvSDlEyWz633M0Sl7vf1BRo4cIWzYOEhJN960BUW6E5ZkV+aVYdthsieN
	MD1osUbfYTe9eaGN2Yez8MDEIOJp2Twqsybc=
X-Received: by 2002:a05:6102:41ab:b0:7db:1b35:5dee with SMTP id ada2fe7eead31-7db73254c36mr3463619137.20.1797023899684;
        Fri, 11 Dec 2026 13:18:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72f12879sm1582184137.10.2026.12.11.13.18.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:18:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 13:17:27 -0800
Message-Id: <DNI7SEZFDT74.3PEQE9A49QXXM@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Mykola Lysenko" <mykolal@meta.com>, "Willem de Bruijn"
 <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next 08/15] net: run the legacy XDP program after
 multi links
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
In-Reply-To: <20261211123044.4037985-9-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org> <20261211123044.4037985-9-razor@blackwall.org>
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

On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> -	empty = !bpf_mprog_total(entry);
> +	legacy = dev_xdp_prog(dev, mode);
> +	empty = !bpf_mprog_total(entry) && !legacy;

The cover says that a device with only a legacy prog has no wrapper.
Not quite. Say another app attaches a link and exits.
legacy != NULL makes empty == false, so the wrapper stays:

  legacy prog                       before the link  after it is gone
  --------------------------------  ---------------  ----------------
  cost per packet (your numbers)    3.3 ns           9.6 ns
  prog_id in xdp tracepoints        its ID           0
  native: replace xdp by xdp.frags  ok               EINVAL
  generic xdp.frags: jumbo skb      page_pool copy   linearized

Only a detach of the legacy prog undoes that.
Pls give the legacy prog back to the driver when the last link is gone.
