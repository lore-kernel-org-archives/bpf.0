Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602290;
	b=bDCs9UJgX05y02QYPP4iH1OOtZeE9IFicEgtqvySGgr7lOrA1iEyeKjPQHB+LUpqDhGr
	 A/FbpEdcf/TMHumfQ1d4rQp37POrrcwmAFvwAR3hdUaczCLLfjVZTRmuwDW6j6whypB0o
	 Hb2xBCUvV4SJkqyqSP1rEfXJ2AIwdXLTri0n9WeCrLqWSyJ0CX00JarSkLHYH5QYRAMLN
	 G60hoH/4CCc9a+q7cbP1NwwHam6ddAti9YQYXiL7vs+Rhjlxxi2hhRtlIOLczny91W+Il
	 ZZjCE/qXZYvAvzBTQXymQAGOrCCmCM/6bdG0UFXjji9bPTFFKDFHwVXj9GmXn0Z/bhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KVX/2vzB+cYj3UkvMgLfdtPC3Vb/VmE3259VyoZZsoY=;
	b=jibLbbiy8HuI0OwxOoMHcu/amIfoZhBkV6XpSzANZ3p3zgG+NJT950dDmZGQUAdgT8Sj
	 KV1gGZXJJss1U7V74IVLkJSI8ItcXUAvb9P5Rxgn7iWlde9JtctBzqlF/vURwTL3TqW9k
	 ZSe594TuADpYkFHUB2vN+oHUKqWrVUkTPFAGYWC1OzGFi71+mLOyymFrrhlx5bZJauBd3
	 LGpS8A5Fa1RT8bt4tOXYV0/5jHtkYa0MVYQXBaY+/ajYdaRcMh+FIWrRd7GRE07zB7BYa
	 xCtEQZQfukbARriAEK3a3Fvy1ez+V3LcvFbRqrxth5cS0qSis4Qv6PxGnp5myhRstlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VsFweNhS;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FF5606A33A
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 13:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FF5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VsFweNhS
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a43c0b706so2964629eec.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 05:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797602290; x=1798207090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVX/2vzB+cYj3UkvMgLfdtPC3Vb/VmE3259VyoZZsoY=;
        b=VsFweNhSqfrOGNstAP7nu76TiT2PsiU0LyYmG9jzRtbiXDbDP8JSF355FNwZc1rJIN
         ESziv53nK5N6nvxaZDWceePfHqpHgPe74UJQxLtkQWsQMNd9z3YK2mUckZwsKzetuUNb
         2CaAZHxcWBGFGJ4534d0PdqY0j8IWdtQhKfd6et7O7Km09vNGCwh/lYwNbTGGEwOm1DW
         y1TxB1QSA278M1YLlqD+kwI5ctDq9eJU22RhHk7sI5XpasGR2007n4sx4U6z3R6BKs4G
         ASLQjOQT6J7C4OUQ6zQh7rFXueZqmQyQWgRfqSe5ivlKWI0qq9P5VpvTlcP9mbA0z4PZ
         fDvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602290; x=1798207090;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KVX/2vzB+cYj3UkvMgLfdtPC3Vb/VmE3259VyoZZsoY=;
        b=memyp+AlfiD4aGCpM1iy/EPnejt1qWsIY0hKNB7sLG8TpSmtnywCPkXtF00umfBOX1
         nHlzqQ3RT9Ps48JY3JwM1ewTOKPcbu+Mj7OsBTi9UNIRBlbp+XZEpo6UPXZYqcACdpM9
         DPidD+l+xhbztNyq/ufkC4Om0+02bSZyaWcVmRIZNB1hjiWR6Qe+TdGiDKT0Jvun5diu
         skTfQPQZK24v7U6fr/7AfWNDzgf+olMiB36Q3sYfsP38I+JHfTmoWr6XclskQfHxNnls
         9Mweu4m7kKolH31apZWR/dkFVZYEUmHBQv6HVsinM+j0Hb8R81SSThoTv3PgsADy3JEF
         WGBg==
X-Forwarded-Encrypted: i=1; AL+hErGJjwN8Ninljl5BEPVNwAdOVPnwcS/Nw6UPeDKqiPUrHOG+zpdhLAuZclrFh4oPg1GIWKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlzJIjcuZhrj6BCXsQgCp6NiT3GnldgV/xxabxtF/jpZjmEu34
	jLoPiF6BLe27368szE3aQTbjS6qBjYMcAJjLqPzke1n2oUWlIOWo+LZNclqssInFwXs=
X-Gm-Gg: AZFdTZc1aYOmGMJfkYNkaanmYspF2ck+Fms/LJq9GAenYBAAFIjYhLgM3aqlxTdCQSA
	kHUWBpxgf9VOfV9G2tGk+LQPlhbVXJ2b8AwgEfJFkgu10LFH+u1cBH+EPrGHj/88s97z4ykP7DH
	7uvZLh1/jbqbk40H0SA1KEaQ6xbD4zPIeuk9RivVs/eFi5DQRVlSUmieZfiNnuyQrShg1i0SXtn
	VBFjX6bUneS+mGKEe5pMPiN7y/L8V1TtqfprzaOOhMxJarZ8oU5z5+SmpFJ+dsJLkmGXHSac1gF
	mLM6GxuogcMj6sly7suXDGNjjqR2JbaO5LJmWrFec8hlGqcTUSiItC2nfG/MPs3niMSvLk/lYzl
	SynBTiAjjDH2GUj7W96VQ4h6rla8mnS04wVZb9AMTe6mBxV52cigKzjVvekoA0Ex+ebfJjfJS3c
	ymk8Opz9uwvXzLKDaEwbrGURrxv+QaW1TUtn0xLNb5t2DdmYjTkbeQyfGSpgHHTUZsGlY/ED9DP
	7IPq8tYziA6dyzxhjt+FrtPUX5qmqsdHYLplYNUN2w7ekU6iCcJmx4Im4Tk3550/Vs7voPQkKwE
	qg4uA0DT5J6CKNauAhX68EgpJxW19uBTzQqNoF8PqcN0pdq0coDGJemj8fVgesAKHYjB2h+yeJA
	IyrbTXwDueB2AXTX/+fxTNdBhAgETOiS4TAm+DZGx0i4UM7rZNDyhEw9JpjtFCfUK7LxulQ==
X-Received: by 2002:a05:693c:8806:20b0:369:5583:bf4c with SMTP id 5a478bee46e88-38a7263a526mr4994515eec.28.1797602289455;
        Fri, 18 Dec 2026 05:58:09 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm23378905eec.19.2026.12.18.05.58.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:58:09 -0800 (PST)
Message-ID: <6f9827e1-9845-4dc0-9d6d-9b95d516a402@kernel.dk>
Date: Fri, 18 Dec 2026 06:58:08 -0700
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
 <20261218-b4-io-uring-sendmsg-bind-v2-2-8846c0e6e83c@gmail.com>
Subject: Re: [RFC PATCH v2 2/2] io_uring/net: allow filtering on BIND address
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218-b4-io-uring-sendmsg-bind-v2-2-8846c0e6e83c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

> +void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
> +{
> +	struct io_bind *bind = io_kiocb_to_cmd(req, struct io_bind);
> +	struct sockaddr_storage *ss = req->async_data;
> +
> +	io_populate_sockaddr_bpf_ctx(&bctx->bind, req, ss, bind->addr_len, true);
> +}

The socket's family is looked up when the SQE is submitted, in
io_sockaddr_bpf_family() from patch 1. The file BIND operates on is
only resolved at issue time, by io_assign_file(). The two need not
be the same socket, and there may be no socket yet at submit time:

	SOCKET (AF_INET, SOCK_STREAM, direct slot 1), IOSQE_IO_LINK
	BIND (fixed slot 1), addr = { AF_UNSPEC, 0.0.0.0:9002 }

Both SQEs are filtered before SOCKET runs. Slot 1 is empty then, so
sock_family is 0, the is_bind branch falls back to the sockaddr's
family, which is also 0, and the context is left all zeroes. At
issue time __inet_bind() accepts AF_UNSPEC with INADDR_ANY and binds
the port. With a BIND filter that denies port 9002:

  4. BIND, TCPv4 socket
    plain fd:  BIND AF_UNSPEC 0.0.0.0:9002 -> res -13
    SOCKET(direct) linked to BIND AF_UNSPEC 0.0.0.0:9002 -> res 0,
    bound port 9002

So the commit message's claim that the port is exposed "even when
the user supplies AF_UNSPEC" only holds if the fd already refers to
the final socket when the SQE is submitted. A BIND filter can defend
itself by denying requests without ADDR_PRESENT, as BIND always has
an address, but the UAPI comment promises the effective family and
nothing tells the filter author to do that.

As for the send opcodes, I'd drop the socket lookup and report the
sockaddr as the application supplied it, with ADDR_PRESENT and
addr_len. Then document that AF_UNSPEC (or any family the filter
doesn't expect) must be denied rather than read as "port 0". The
filter cannot know the socket before the file is assigned.


-- 
Jens Axboe

