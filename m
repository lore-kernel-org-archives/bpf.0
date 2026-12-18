Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602280;
	b=1WsIxs3UjGqbvlZClvSE4T3wZmEQjEGoYHE5TGzIsT3QHtWFk5CFbn6U8vbIEcCQ+54O
	 dEuSzCOZ/+twYU6ybCDRATZZCjfGWBbSDudBRiaXi0nQ991G3nkxvjVA5SGufInpKHmTx
	 w6Ea9tEin9CC/N3G2vp6OgHUF4TPkdVkuQ9+DBU8kUIoQWiIqDqo3AmUuk5BtSw0af2Mh
	 2qyiR2TY36yggSNCdrkG1Zijg1x+cmPllKEtKzabzr4zn1uTjKg5lFcE7mz18kv2StnV9
	 t44NlLeAdEkH7HaA/SQqaYy91Ib8zVsoqYP1BWj2qvBLxwkNKVjqcvPOCyt5kog59PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zgwh9PMZbplr1y2q+FKYZEdX/0zBlNy4uvV+seruUj4=;
	b=YGilPIt5ORLgV0x8uzUfQoCg+tR3v8XXF4urylBnUsIgD0BhsWtm4mwb4dYax+Oxkc/H
	 B59vCu0CQLbply/JJPV8FENBd2cA2yl+eWJ8gLR9S5RkLv7drqvK0uMlm/8gl+LryoIqb
	 cLY0NU+46CggmAtWNNHESNs/qu+PMtYsnPj7XbcC1yNDJlGNM/hLxt+Hm7vjEDdt9phAa
	 S6I45yl7gAmSddAJCuEuolNGmMsT+GbmozCm1JZvYTeL9eyvZJfrwF5ye19ABpCTNP5Zv
	 WhZvpL2sWsTrCSHiw5ZzCZ+cCiciPObU3gMeGB507S80itwZ0j9NpK7FBo4W/7x9mrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zzvXT8a3;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9803C606A332
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 13:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9803C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zzvXT8a3
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b7839816d1so2664323c88.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 05:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797602279; x=1798207079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zgwh9PMZbplr1y2q+FKYZEdX/0zBlNy4uvV+seruUj4=;
        b=zzvXT8a3m6ISHS9byEcT2fehh2Sq1/csgq6SN5hBJ3bpJXDcWNo4gQkiSbHizNO7sF
         zqdHA0wrKhao3Zw9kfnsFcDfnEn2mF/a1bZNXwZqUhhLQBb/P5laoAxyHL6HkBrjplMK
         ZW9BLef4QehqxRJi+ptvVl8d0OrcDMXT24VzrUB6EVm8Zp4spk5O5PrXkqTJEEeQ4RxW
         hrUeWBBkWtYoqeFqdkdTucEx7do2fKOnKyB7ZDEiBGtM36QJY8u671nh6HpVr3sIyYjb
         50We9LvbZXs+05BiSZzxCkbHNfQEZRFfFHTTFMwtxtmmuinWynmZZD9zJFZgEHf4kJvQ
         Hjog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602279; x=1798207079;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zgwh9PMZbplr1y2q+FKYZEdX/0zBlNy4uvV+seruUj4=;
        b=Wyo9XOyjabp48L769AqdpXX1JVUPsUs5dA6ELCUgPJVJKkU4U5m2XT2QAobgjdlO+B
         peAYZEBPSvJ322QAHprbl+6YWB3hi5VQLuuapDYakdNk+VHv7uxEQ8OJ8Tv5cdW4lZvR
         lFbwA5fv6RvbG7xWne6geFrYZqF4FTlByRP0zmPB7bJhgR5Ehx3Ry+d4ueYdohy6+S+9
         eUlafKEq/ReyP7MV5j02y2Z0ZApZBj4QJ+Y0oo/ODTlQAM+rqrJV7sY94SCDvFSIgN48
         viDc7AmiYYDpYAEjcn6qfODPMAVLM6sjE1KsUgWO/4vlB6vT2E7Vm483n84033QVWXyu
         KQhg==
X-Forwarded-Encrypted: i=1; AL+hErEUuML9JhJn/ljUnNI3IchnvjSK9hipsq7qlr5/WJsFQJLea2arc23d2ZADr70OSsa1kSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqiJZ6jJ8ke5VxZdlT00Zd+AGUIrfn9PAF6GojVuv1UxB0CBRa
	9jfL/DxePjJzVOPuZCmHfEv2AG+jNJyg7z71uQqgXeDWoSSkt0644OKktCdtQlNQe9IQeNywL5k
	EuNGWCjg=
X-Gm-Gg: AZFdTZdvMhRFoJafFbQi/Nm5P9C2Xlf0CKbrXcb18JiTuEPQOIV9adB+HE/FuNJgSXP
	AC5r4vCPR3UDsDRSFDNtAxyloEY8jiBWtRYDcubwYTlzU+ui98UQqkGX48TgUthxn9yijz+yyxV
	OyJqBsxWsX3cDGpShp3eIH00C0XHFD0P9SaDIgilIUALSET62vAqPJ1RFLTnH8ZCpXBYh76ra6u
	lGoy1CT0qNQBHd7Z49eO9HrCHQMHO4oOtfOQbYisN2kxu0IKlDRsTWqrf8AQVbKiyBXcnIN1z6K
	1xbm7vuV8wZ77C0lv5N9MJknrFFiNJNXsZSWk9xDB0FtNUk6s9QnllLQ04dUOqyKAXW+zb4eDJu
	lq4LIkAeKH1gKdATH8IeNuAAHRNVmL29UdlTn4bSzQU4LFtALFGQHnYdeHeME3BqtuGozL4QgKD
	rTEWcWLA5BrSwaVu9zDb+UBKn7QruIZSLiCPbOoYw4+Kgd7U9v6t2LZQsDQ/BNow7RXcnQVl60Z
	VIJUFPrmQ6kPFPX8ee14ZY8Ztd3d2jxxkt98wkWQ7K8LRunp7C80VAmowuQrg4pAnIZ+6IMnQZm
	XrNzbTzDh6yAZIIhLr/J75jLL4TPL3VMKLuyruITk4UoMccor+MDv5D96OjmOm2KpLRbFrrhFc9
	6dTHsMH6VycufEsdjFnau9Mz7rsFECTyEc+q90Swk+zGx3bw5qbWjCKAKj0TqpMXXlKQ++w==
X-Received: by 2002:a05:701a:cb8c:20b0:1b7:78c9:68b6 with SMTP id a92af1059eb24-1bc0acc866amr5030215c88.12.1797602278588;
        Fri, 18 Dec 2026 05:57:58 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1be1836f8a2sm7674738c88.2.2026.12.18.05.57.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:57:58 -0800 (PST)
Message-ID: <5e3a549e-22af-494f-8779-8cc1508fae89@kernel.dk>
Date: Fri, 18 Dec 2026 06:57:57 -0700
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
References: <20261218-b4-io-uring-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com>
 <20261218-b4-io-uring-sendmsg-bind-v2-1-8846c0e6e83c@gmail.com>
Subject: Re: [RFC PATCH v2 1/2] io_uring/net: add send sockaddr filter context
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218-b4-io-uring-sendmsg-bind-v2-1-8846c0e6e83c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

> +static u16 io_sockaddr_bpf_family(struct io_kiocb *req, u16 *sock_type)
> +{
[ ... ]
> +	if (req->flags & REQ_F_FIXED_FILE) {
> +		struct io_rsrc_node *node;
> +
> +		node = io_rsrc_node_lookup(&req->ctx->file_table.data,
> +					   req->cqe.fd);
> +		if (!node)
> +			return 0;
[ ... ]
> +	file = fget(req->cqe.fd);
> +	if (!file)
> +		return 0;

The filter runs from io_submit_sqe(), right after prep. The request's
file is resolved later, by io_assign_file() at issue time. So this
looks up whatever sits at that fd or fixed slot when the SQE is
submitted, and that need not be the socket the send ends up using.

With a link it is fully deterministic:

	SOCKET (AF_INET, SOCK_DGRAM, direct slot 0), IOSQE_IO_LINK
	SENDMSG (fixed slot 0), msg_name = { AF_UNSPEC, 127.0.0.1:9001 }

Both SQEs are prepped and filtered before SOCKET runs. Slot 0 is
empty at that point, so sock_family is 0, and:

> +	} else {
> +		family = sock_family ? sock_family : addr_family;
> +	}
> +
> +	if (!family)
> +		return;

the context stays all zeroes, ADDR_PRESENT clear. That is exactly
what a send on a connected socket looks like. When the SENDMSG is
issued, slot 0 holds a UDP/IPv4 socket and udp_sendmsg() takes
AF_UNSPEC as AF_INET.

I tried this with a filter that allows "ADDR_PRESENT clear, or
AF_INET port 9000" on SEND and SENDMSG, as an unprivileged user:

  1. plain fd, UDPv4 socket open at submit
    SENDMSG AF_INET   127.0.0.1:9001 -> res -13
    SENDMSG AF_UNSPEC 127.0.0.1:9001 -> res -13
  2. SOCKET(direct slot 0) linked to SENDMSG on fixed slot 0
    SENDMSG AF_UNSPEC 127.0.0.1:9001 -> res 1
    datagrams received: port 9001 1
  3. SOCKET linked to SEND on the fd number it will get
    SEND    AF_UNSPEC 127.0.0.1:9001 -> res 1
    datagrams received: port 9001 1

Case 3 is the same thing for a normal fd: SOCKET returns the lowest
free fd, so the linked SEND can name it before it exists and fget()
fails at filter time.

A link isn't needed either. Another thread can dup2() over the fd
between submit and issue, or an earlier request can replace the fixed
slot, e.g. swap an unconnected UDP/IPv6 socket (AF_UNSPEC means "no
destination", context left zeroed) for a UDP/IPv4 one. I did not try
those two.

I don't see how this can be fixed while the filter runs before the
file is assigned. It cannot know the socket, so "effective family"
is a guess.

> +		case AF_UNSPEC:
> +			/*
> +			 * UDPv6 treats AF_UNSPEC as no destination (uses the
> +			 * connected peer), while rawv6 uses the sockaddr.
> +			 */
> +			if (sock_type != SOCK_RAW)
> +				return;
> +			family = AF_INET6;
> +			break;

This isn't true for every AF_INET6 SOCK_DGRAM socket, even when the
right socket is looked up. l2tp_ip6_sendmsg() does:

	if (lsa->l2tp_family && lsa->l2tp_family != AF_INET6)
		return -EAFNOSUPPORT;

	daddr = &lsa->l2tp_addr;

so AF_UNSPEC there sends to the address in the sockaddr, and
socket(AF_INET6, SOCK_DGRAM, IPPROTO_L2TP) needs no privilege. Same
filter as above, plain fd, socket open at submit time:

  5. plain fd, L2TP/IPv6 socket (SOCK_DGRAM) open at submit
    SENDMSG AF_INET6  ::1 -> res -13
    SENDMSG AF_UNSPEC ::1 -> res 1
    L2TP packets received on ::1: 1

This is the general problem with the approach. io_uring now carries
a copy of each protocol's sockaddr parsing rules, keyed on sk_family
and sk_type, and the filter fails open whenever that copy is
incomplete or a protocol changes.

I think the context should describe the request and nothing else:
family as supplied in the sockaddr, ADDR_PRESENT, addr_len, and
port/address for AF_INET and AF_INET6 when the length covers them.
No socket lookup. ADDR_PRESENT, which v2 adds, is what was missing
in v1. With it an allow-list filter is safe, since "AF_UNSPEC with
an address" is distinct from "no address" and gets denied like any
other family the filter doesn't know. The UAPI comment has to say
that AF_UNSPEC with ADDR_PRESENT set may still carry a destination.
That also drops the fget() per send and about 90 lines. With the
populate helper reduced to that, all of the cases above are denied
with the same send filter.

> + * flags is a bitmask of IO_URING_BPF_SOCKADDR_F_* values. If
> + * IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT is set, the request carried an
> + * address and addr_len is its length (clamped to 255). If it is not set,
> + * no destination/local address was provided (e.g. SENDMSG without
> + * msg_name) and family, port and address are zero.

With addr_len == 1 the code leaves ADDR_PRESENT clear but sets
family (from the socket) and addr_len. ADDR_PRESENT should be set
whenever addr_len > 0.


-- 
Jens Axboe

