Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996552;
	b=czYfKHKtDRHNUd+U4xMCVdDRQURBvcNG74YJF7IleA+JtojtqOLx55JX3ateo8hb0pzD
	 1LoQQcnrFwFi0ybaZImLs/M9vNqB+nl0s2UwzIIbnYSbZK+57J0fU7rUcqIoLhpPc9qTJ
	 /HavqW/cEVbXFQEtE8s7VAIk9gYSgX9BaEohgEEDyF2Heo8IkMzGi341hQyO9MhvhR0ak
	 /5z3pmQMYnnjaQ1HYm4x0KEDGz07uEb8hEFXMCPe5M+BzNDG3BVHy8/3h6L0nDjbjnGqV
	 vO2xuDrccOhAchPH0AvIuLabNbxziI2dBJVtjWpMsA+rofeLeVN9sdbTSv3RrbJetRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=L3cdUXq/XUIrcVj6XR4CcwZ/1xFVzKzQudlV5c60dMo=;
	b=t7GPMJqaQZM5essJQBi9rY5PckA+YoJsPM3C5HnOit4VsgaQqUhKg5bv+TppK3/fhufs
	 V9A5bI+t0qw2YkBkBKXOWDg9+TDnKTX/9VkRcZDQVkcr1tCrsny88a5THvgBfVo2QwxhE
	 xrc0VStYRkbF8mHXdTbd6Mv/QiFo/mehYTp0mjwpswOZ8AMa/eNwwy2AReEwLnO+L6D0A
	 aJr+NYQ9NEUgVvLgf/BiinT24z8WM4wbq9J8axX36em4Y/z/kEHvrA9m6OFVsvqOOuCY8
	 D4OkJWwAMBrdYcKHYRhuT/F+8H9Cz74zAvk53gjPlj7r1x6E5kdIU+q9ip2kIVsoXEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44159606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 03:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44159606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so1735392eec.1
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 19:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797996550; x=1798601350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L3cdUXq/XUIrcVj6XR4CcwZ/1xFVzKzQudlV5c60dMo=;
        b=SmsBG4uHKhtrRmfRsKvPH8xGpKoWDN1Sog4FHiUzp525nhm/Ir8ra4IV7uTyonU3Mp
         5/CFavUUJb/FOlL/xx8oACkuBbutJfuF9X0TN0RoA09PBsO2eQgckxJLv6oiHdDypZTe
         IqgeSNrJoOSjVR76FRuKi2ME4umKxzbepExKd/8rJfQPZEGT37SJYjHknSOOnncSmkUk
         gcCvTynu24DW7TbXVcjKouc/ef5vEHaP8F2aoCrDxWyzWDjvddsjJLQDsshiUcAtsAWs
         X1kxDSr41qyv5vifGy6Zh2zvSJNBUv8rWrcfEw+5KEZdx9eYkRCjhBN3k9QcKLz2rEBr
         0/mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996550; x=1798601350;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L3cdUXq/XUIrcVj6XR4CcwZ/1xFVzKzQudlV5c60dMo=;
        b=H9cc9K/cqwY5IcpTT7cWZ0mPYOMhTJw3OQ0mIS5p1GOhmH+Md3xdKNgfWuClWdCIlD
         SwobPtS8wh5RBoPVgl9IXDQL2uQif1niAudoCVDraKDeMosuMOZQSYPeW2asCUJg2qTq
         N4cXnPg9wjD6B1shERAiJKb45TtGWrs6ALPt3j7caK+wsWSPIJIKrvN6ZGbdW8FHAUbc
         y5JT1cRoUj6CjDQ5cFUlVNHOJsLuzNcCU51xd11W3dGXG9WsOHDaFM/q+cRYKZT+NUir
         UVRCsSZ+Xk4XbstpcW/Z+xgo0UbE1ztruYMNsK8gD35m/jhhV2yEU4RrFmomrY7LIwHa
         6sJw==
X-Forwarded-Encrypted: i=1; AL+hErEqLZGVDih34jviqn4RffvR4378L+pN44xZtT8R84yULeO3SGGJHPEmdtsTvSRo9fjjEss=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAe7ykI9bXnmZ/Gif5cp9FZCsHhkYMg7GMuZzi7+XC6pu6GSNX
	UcLRUzRgCPhDNfDrqQnBxwo/7FJ5j2B0wo5KyAIMnVhDUcqzclREpuqhYOXSBiOxKHk=
X-Gm-Gg: AZFdTZcQpmKA2JlYm9RAIN5EPSfljkmcVa3eUx7pG7pLUZto0noz3Up3CzsZ1bEWwz0
	nEdn1TQxoibRqbneNJaknY8xnQogKVMYnXzmc/qWbUlpeuioUj4e1y2ES3Ynf76eFzb6EAzBkNT
	J0sX69XQPCEjJQ6xBYdavzJZF2TvAmlUke6cU1a9sOupOz1EBhn0RZ/SnAKuWNW+zSaoIs52MUz
	jobe8HEksSV83RjiLjwFkmMdefikCXZwa6vzhBcXcDGAXN2J3286nuQ/LRq8Ivto/p5ew3qbtEi
	sQkALFG/dN/tyXBZuDqJlavFYg5zUDByTii8sXs3QFZDuGktVjriq3gqNN/qE5CFVjWfx6LeXjk
	3BxrUjbZESsdVG3AcIVJgsghrOO6FdYNMVeBqThoLIpP6ltTSEKYJpr1LeTEgE9CJB7GCyr2Zcp
	lmGQPj/TJH6tIIqKwygdfSX6pASr0O7NaHSIAx2G5UX74jYNuBzr90DQWc8DqXCEeL98KRocMck
	PeJq8upnjIiFPMtbcfXizMLbGxKAJkM+vgAVZjm5bzy28/fuvNW0eLaKlS0NjdI5mTGZeJTsOuL
	yvMJoDqm4rOpWyQwJi5gfeq0rsvf9KKI+BbTLSxdNTtvqAwnTcCHWpoSyx6x9zNxadGWkiNs+O0
	uE4inLfGc3SR/1uTzbgT73ftyosptBsQznaA5XSKfHfzwI1FVBVZZtH99ou7fLo8tFm02Iy/sbA
	nlprT3FLEYWsctxrt5EA==
X-Received: by 2002:a05:693c:a8c9:10b0:387:2e08:8085 with SMTP id 5a478bee46e88-38b27972180mr3772960eec.31.1797996549679;
        Tue, 22 Dec 2026 19:29:09 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm37393507eec.28.2026.12.22.19.29.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 19:29:09 -0800 (PST)
Message-ID: <47bba591-07f4-439d-a049-5e670f144b10@kernel.dk>
Date: Tue, 22 Dec 2026 20:29:08 -0700
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: w1355457260@gmail.com
Cc: io-uring@vger.kernel.org, asml.silence@gmail.com,
 linux-api@vger.kernel.org, brauner@kernel.org, bpf@vger.kernel.org,
 auxcorelabs@gmail.com
References: <179776880693.62062.447167484027149051@gmail.com>
Subject: Re: [RFC PATCH v3 0/2] io_uring/net: expose sockaddr filter context
 for send and BIND
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <179776880693.62062.447167484027149051@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 04:13:26 -0800, Zixin Wang <w1355457260@gmail.com> wrote:
> Hi everyone,
>
> Thanks to Jens for the feedback on v2.
>
> This is v3 of the RFC. The cBPF admission filters expose a sockaddr
> context for CONNECT, open_how for OPENAT/OPENAT2, and socket creation
> fields for SOCKET. The send opcodes and BIND can carry a sockaddr that
> filters cannot see.
>
> v1 exposed the SENDMSG/SENDMSG_ZC destination and BIND local address by
> reusing the CONNECT layout. Review identified that omitted msg_name and
> an explicit AF_UNSPEC sockaddr both produced an all-zero context, that
> some protocols interpret the sockaddr family differently, and that SEND
> and SEND_ZC also carry a destination via sqe->addr2/addr_len.
>
> v2 added an extended sockaddr context with ADDR_PRESENT, but also looked
> up the socket family to derive an effective family. That lookup ran at
> submit time while the request file is assigned later at issue time, so
> linked SQEs or fd replacement could make the filter and the operation
> see different sockets. Protocol-specific family guesses could also fail
> open, for example IPv6 UDP vs L2TPv6 AF_UNSPEC or dual-stack SCTP BIND.
>
> v3 drops the socket lookup entirely. The context describes only what
> the request supplied:
>
> - family is the sockaddr family supplied by the user (zero-extended),
>   not an inferred socket or protocol family;
> - flags carries IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT and is set whenever
>   addr_len > 0, including addr_len == 1;
> - addr_len records the length of the sockaddr copy used by the request,
>   at most 128 bytes;
> - port and address are populated only for AF_INET (when addr_len covers
>   sockaddr_in) and AF_INET6 (when addr_len covers the 24 bytes through
>   sin6_addr), and are zero otherwise.
>
> This keeps an explicit AF_UNSPEC destination distinct from an omitted
> one. Because AF_UNSPEC can still carry an address that a protocol
> interprets (for example IPv4 bind or L2TPv6 send), filters must reject
> families and layouts they do not understand instead of treating zero
> port/address as a wildcard or connected send. The UAPI comment documents
> this; BIND has no valid address-less form, so filters should reject
> requests with ADDR_PRESENT clear and still reject AF_UNSPEC/unknown
> families when it is set.
>
> The context covers all four send opcodes (SEND, SEND_ZC, SENDMSG,
> SENDMSG_ZC) and BIND. CONNECT and the size/layout of the existing
> io_uring_bpf_ctx fields are unchanged.
>
> Known limitations: non-INET families are family-only; AF_UNIX paths and
> similar data are not exposed (unchanged from CONNECT). Because the
> context describes only the request-supplied sockaddr, filters cannot
> restrict SEND, SEND_ZC, SENDMSG, SENDMSG_ZC or BIND by the target
> socket's actual family, type or protocol; SOCKET opcode filters can
> restrict socket creation fields.
>
> The changes were tested in QEMU with updated local liburing tests
> covering SEND, SEND_ZC, SENDMSG, SENDMSG_ZC and BIND, including
> explicit AF_UNSPEC handling and short/long addr_len boundaries. The
> liburing patches are not included in this series.
>
> AI assistance: an AI coding assistant was used to analyze the v1/v2 RFC
> and the review feedback; the changes were modified and validated
> manually.

This looks better. Since we're in the merge window now, a bit too
late to look seriously at this. But it's in my queue to properly
review and test post that.

-- 
Jens Axboe

