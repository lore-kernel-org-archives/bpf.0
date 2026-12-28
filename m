Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498047;
	b=ci08yu7QwSIKkLpEqtRqG7f31uFoGJ24FqKZs9Nl98IUPIznvAR9eptkHexnmrGE1jKw
	 8G4re3hH4ds1CuwQFfsPs3bB8vuO7R2c57sATkzcf+bEgyG/nYvwWjY88z2ipqwKVd2cS
	 xZ7nBetnRvPtoIThoUoADrKvFwJ/E3NJ31PMpvvAkUvBXehPw/+gb/oB8Ktgax5fst+TK
	 eJjNpcDLjix3y1ZEAjE4fUdLg/a0+PoXE6MhOnKSDmCflr9XFK+QvzGtrTeAJRewf5Cz5
	 PfqMJ9TjcK/kAqzPzuyaqapElnrqDWAEGyJZWWn4ShtHOnwNDvU/3/+5/yP2WMiXW9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wlYYb8TgTAWOvUL0O0Nffre6SPp1ce1bSas93S6XJYM=;
	b=b0JLDQVmfw13X1oBESNqCm4zo1SsbRJ6MAnH013JEYauJZPX+NQZjVY0jQxarV/+XyfM
	 OqELkIoVXOjFM6yAHrGikMnmiEi4BmTOIb0nDe0ysJBCAHQXQZS/p6h2KqdAN1xjesAL1
	 58TtQvlJHP/Y/fm9PFVGnxNqHMk/L1m4Y9uOWh4lvS/X2/yWdAmFRLiISO7iUDNGi7jvB
	 8/0k1PCEWLpunrM/KAy4RfCJUolKIlOzfTvy+Z4ZrpKuQnkARt043kcnIvAt9N8v0iUF1
	 IDzBPBEByn2JCXGX/aOzVO+oxZqSAQbyMa3kFirx+mm65S96xL0VRZnPiDx7qnAVSog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KVeU53u;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE40606A682
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 22:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE40606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KVeU53u
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso5803683eec.1
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 14:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498046; x=1799102846; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wlYYb8TgTAWOvUL0O0Nffre6SPp1ce1bSas93S6XJYM=;
        b=0KVeU53uOEx74tBT/UpCBtNSjkmN237u2eFIStRbVHKTt9kK9W540HSlny3/tcBw5M
         03rTjFfXAFV7i4AHGz0D+cLFG1+CGk5VRGrNbDp3q1qU5LX+SJPjf3Ztu3dEcWB4BigR
         N+v7WhyDCJQrD/OP6QEaRyq2gal8/k4+2prYfo5DPft9rk5dBp3S7ZHSPFejiBR4DCPP
         0/Q5nYBO0PZQQarEgMSzYiBnsBxYYMmrBUhf8EdPevYQMLX+rwH5xG1vhR8Wd2wMxX16
         GbyWnR9ls6FEhuKXvglcxHJ18jGpqMh3qpCj2K6wIz74QYU39CKxHtzCffQY44Xo+M7C
         dEKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498046; x=1799102846;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlYYb8TgTAWOvUL0O0Nffre6SPp1ce1bSas93S6XJYM=;
        b=yORvbyTbQbfpZc4d6He8nQM5PSXQmTUF+8tt10LK9dRoDCqRZG4jsmdcv85CrmOTDb
         R6RzuL0zgB9uIU5ihUiNnbpY2Z4qha2EQU8N2LwLptYmBARdTN8DJgoXvpNYghM+LS8q
         tuWHdCiV46Vx7og5eZhXuQ+Wbcswx17qxRUnjkMvlvbTFBDz6GhnIpPAWIQ5D9bwQ7R8
         B9BkDHPt1/NAjh2v0XTYqpCzHnGTWxZIE/cDim//AAzn8Ra5g/O8+V5T/MScVtMHq/8y
         iUV1PIu+jj3b348O25SXkcIhucKcYOxhtO+mwFboiMPI5qmSaBCYF2yb1iWTFaioXp3U
         TCWQ==
X-Forwarded-Encrypted: i=1; AL+hErFXE1yVb5kauUY60Vp1mwoCEk055wEwQeG5hG6yJrFLk3OkMJCEDGtrT7QuamNEUpsQYF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH29lX34PZq64Fd7t0cWxpESu6jUfQWDpT2kYlyQaCgoi/vVC1O
	4Uq3n09Ur1OylYoxlBWWipxWbn3dtOx1ersL3DwJUnTXkpN3jIHHtuP0
X-Gm-Gg: AZFdTZeZIdSCvXEsKVhtc4Z1RlyV+7JPUt/P6g7pRn0BCg+7bQ1PgZD1Ig6KOiUF2Qw
	6cooMllSsylbeyFf8WP8IC8/48UxLwCGUjkRw4u0S4wyumLeZqOezyNMvUM7ugAYhC2aXwp37+Y
	oujvrA3g0rOd9b2/ww6q43glpffJKLv9+tn5QJRvhV/MWcaQWMAwXDjWdQ4e8qjqrcCGJBpWZAx
	/6ioh/+x9zbYNfoRXLp5Op7/DmTuaNJEqpTexxifR3+b2NtdezO/lZZax/B8PhykL8+r6siFIBy
	4LyREmal/qDIgi09kQBEJg6TQYGLv76g41OPCgs5FcFaKH8vcTuBC2awB0jxk/EZ889eCRNBxN6
	em2fnBGufB/tYoWlKN1v5m6LuG7ht9NuRktcOjYkLi/puEsAg94uVoxsvE5wQjK6MgZbaqarCMc
	cvySiWYZgiDgsHkdmio9+PomPZ2lx8ch40UFC+D/XesMKipPi/rzEBWQXdwrC4lm2KvIh9N6vOj
	y4FU+e5ydUo3hlOXrjEPnSf8m9vQA4HUC9wEBst0U36f1QuRAa5pqZ+2xLeZiuKLjqnruh+Mz0R
	IQARb+t6Z9x52Xv4NFpXVyX4x6RARnrIy1vHLCc059G6M9F/tYDSCjB/z/tszoqMTA==
X-Received: by 2002:a05:7300:e686:b0:382:61d0:f375 with SMTP id 5a478bee46e88-38b18205cbfmr34414766eec.7.1798498045709;
        Mon, 28 Dec 2026 14:47:25 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6a::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm56455776eec.29.2026.12.28.14.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:47:25 -0800 (PST)
Date: Mon, 28 Dec 2026 14:42:31 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	=?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH net] xsk: don't expose the TX metadata address as a
 hardware timestamp
Message-ID: <azLlQXoOtGk_nHxS@devvm16445.scu0.facebook.com>
References: <20261228121924.1200-1-sbfmt06@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228121924.1200-1-sbfmt06@gmail.com>

On 12/28, Minjun Choi wrote:
> xsk_skb_metadata() stores the kernel address of the completion timestamp
> field in skb_shinfo(skb)->xsk_meta, which is in a union with hwtstamps.
> That is fine while the skb belongs to the sender. But a packet sent over a
> virtual device such as veth is received with the same shared info, and
> clones for packet sockets share it as well. A socket with
> SOF_TIMESTAMPING_RAW_HARDWARE then gets the address as the hardware
> timestamp of the packet:
> 
>   hardware timestamp -47801047.176400072 is address 0xff562d33803000c8
> 
> An unprivileged user can do this in a user and network namespace. It tells
> them where the kernel maps the umem, that is memory whose content they
> control.
> 
> Keep the pointer in struct xsk_addrs, which the skb destructor already
> uses, and allocate that struct if a timestamp was requested. The hwtstamps
> field then stays zero.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64 with single
> and multi-buffer packets, with and without KASAN.

This approach works but it does require extra memory. I wonder whether
we can solve it without it? Maybe for this sw tx path we can
calculate the tx_tstamp offset in the destructor? Then we'd only
need a single bit somewhere in the flag to mark the packet. The
destructor then will look at the bit and do something like xsk_buff_raw_get_data
- tx_tstamp_offset. I think that should be doable?
