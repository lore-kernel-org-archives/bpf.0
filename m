Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814191;
	b=UzR/MAvXJmyA4DmUP0GEzV/QjWxm+LXJXnB00wFCspyM10u/VY/BNZ5JziPNvvw5t+yy
	 IrHEgT6YP/aGZxUX56qIc5k4m4c8gpOCH5Qe9cifiFR/5sBRL3avi2GTL2HOdk7i88uq8
	 7yFfS1vXTO5jmH3/HwngK8NK75pkaF3iNRvbfI+bmm4LqN6S5kcG+zg8GJ4dm6uPRcB4F
	 6e7XvGKwiFh26qX9B3VY0YtNyPMLJtm1cCyTVMyA7gMhkQ0PdZIesdyXxDsxPUlBdluCV
	 jxlAk+T1QuBB6wrMxRqUpRjA10JYN/wkzRIxOrOWOHlM2n2qL7h537P7xKSJcHi9gfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814191;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
	b=27ooi/ZU4pURASOmS+yk4nNVUp9CsXnp/pgQi55PNDP7A3jcjE3DB22XYYLHJ/K4GBRy
	 uHg+IdblvdPQxXBicUVhkbr8tHGKP5FP456gwKw0TMVeJbtHywkaPOwrS7OiOMrOR13BP
	 GPQrxa7xu2yYJ5SnvEQ1CtyvRELT5YUq/plrKXM5oQd9KQk+4pCh6Lixh26B8JfKE7Bc1
	 ipDUyVBaOzGppLUIZQZiH/d/W68J4zGqnObvlwtfHbUN2OjPRAiQX9XkPL/ofSdfpeACb
	 fdC8CVkVGlt25Vrm+/c3Z0w5WWjOXRMiL3aQcUz1hybJJ64vPbGMpb3iDewFYTqUzfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z7e4AU4d;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="rlqGKd/9";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AF3606A334
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 11:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09AF3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z7e4AU4d;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rlqGKd/9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796814190;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
	b=Z7e4AU4dXkvwvdNjmHi1FQ3hgu0jyWlqUgT8OE+Oa1q9v68RyNKFsA9zmcKkt08OLkg+Jl
	dsAxSD06soE9GtSXh0peNUjis67NR8qnqXGw9KCMsnfqj3Rg34Flplq/hn2l8nZLMIy+iH
	JvuP+ViI0AXiiY2qtWjI5Qgu1tdcWwY=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-596-tChTry0-OmmGs-ukfdnNPg-1; Wed, 9 Dec 2026 11:03:08 +0000
X-MC-Unique: tChTry0-OmmGs-ukfdnNPg-1
X-Mimecast-MFC-AGG-ID: tChTry0-OmmGs-ukfdnNPg_1796814187
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc0743d26bso6272215e9.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 03:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796814187; x=1797418987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
        b=rlqGKd/9H0UX81vIDI71u3IQKu8lpd2cP+BZBkEMsuge1S3chDSMbSNb/myRdfb+Ji
         e7HEAbnicTq75izkgKBDVdyf2/XCeXv6EGcxB0Pj9o58x0UjJM7Fzwfn3Djlk6UAashM
         ptiyfF0PQJOtHc7TAur1lM0R22dYsHrmr7FsMK1fupj9gO+Bs0Hu5JLPFItEAlZQ6dlf
         qyhuJBXs2331VjOMem71oMVPPJsyrdtXzR3hCtrHOiWvl6ZZ4OUl0R9P+8+rgh6J0h1X
         5yuMVE4xFCZrAh9NF0tAAciH0RKFdNBv6f6wWOGt8Xcqlm0HzZ3opz7dLJIAw0v+cvLF
         O9GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814187; x=1797418987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
        b=XKWuIqJx9Pi8JgdpnuFTUwmist+brqY2Bgx3sCh1nSrEHLiDYAsk7jcXmsyxO9US6H
         QQJtSbTlNfrql1ve6bNcUI+YUxAu0rkUVPytluJCjumZgB8whmvL4VzDUaOkzzhbrh5t
         c4dsMnGSj7tM+5tmLeAISkN+/LNZrfG+y1OcMrog2ZQAnbmrWT5czM8BWdxOZraGMFaO
         5sbEBNv9TycytNPvrM79dnlyrJAHktVzyKJ8rymF48dtnsdTR7fBOpah2PYHkpkuQFHH
         Q9BDUtwU8osSnjsOFDsAGLxYFn3pYzqpH0jU3QjEUwlstp5850sFAyc7tiZhvEDS9Yhf
         YUdw==
X-Forwarded-Encrypted: i=1; AL+hErFFPscKb52Gukn1ADTyxjGeV4giL1GUAps40kDlPdGWKot7qdhW/hGLtWuhmbCxt76Nm4U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nisetqKc9Q8U2fR8oCZPH0UG4pBMLreERhecaUcuTEoPPOS6T
	vkGFhBDZKMOcxLY6i6VJXMeQYMSVTTV5PdijzqdmaJnYRKulQkc3e1BOj+/ZpskSzaOmjG9SOyT
	VRF1UzBKOaz5Eg5TcPSAHcqu2SSBOjrdAeTv/KmxXo05mHr+6mOeN7Q==
X-Gm-Gg: AZFdTZdNq4PWdRoaR9nJtVozP2BZk/KekrgbPaMDVJKCuou1eYhLSNwHQ9HZ21l6+LX
	vJ7+uThmn2TjLq/HflMls5JyCDechgJk8yH2Lc9p0YxKYQa+5CDw/n6jGsMcF1Bg1f8wPS8lfEG
	SjEHVU77w9J5oyHqaJLtTxPAp7pAfTV5tSznMfB6TBhqM0Q104HrTcbhoBljT57mkOtEE9YBuNO
	7V4aIy4W5L/dILgS2v44lyH3yrx2uNKSst777glV25V6mRja8F71UvGUDG0ZNB/vrIpJsB4zz9/
	sCFkNrw/CGdh7GSMJokAiVWhhyBJa7F6qRdZQobNYsmsvUJNpPfpTHztwapBXLsFEGrBC09twP3
	eqlDGhWc+oGzMcD/ifr4PCEvW2Ap+UW7D5Wl20Zk4VPVWMOoSakT7A9dKIViSQk0iQ0KWuD9kzN
	lQkZ1tDmO7GFTEskNVurQ0EYn3MH9DLi+Qf5MSw6qgYzY=
X-Received: by 2002:a05:600c:19c8:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bc0ed2802emr46170595e9.9.1796814186855;
        Wed, 09 Dec 2026 03:03:06 -0800 (PST)
X-Received: by 2002:a05:600c:19c8:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bc0ed2802emr46170125e9.9.1796814186448;
        Wed, 09 Dec 2026 03:03:06 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e05c5fdeabsm4744692f8f.0.2026.12.09.03.03.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:03:06 -0800 (PST)
Message-ID: <595c7b2b-ddf7-4ef4-8e90-ecb878dbf19d@redhat.com>
Date: Wed, 9 Dec 2026 12:03:04 +0100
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
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation
 failure
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Michal Kubiak <michal.kubiak@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, kernel-team@cloudflare.com,
 Jakub Kicinski <kuba@kernel.org>, stable@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 John Fastabend <john.fastabend@gmail.com>,
 Jesper Dangaard Brouer <hawk@kernel.org>, Alexei Starovoitov
 <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Frederick Lawler <fred@cloudflare.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 00:01, Frederick Lawler wrote:
> In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
> NULL when it cannot allocate an skb head. ICE currently clears
> xdp->data before checking for that failure, then passes the buffer to
> libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
> find and recycle the page-pool buffer, so the NULL pointer can cause
> a page fault instead.
> 
> Leave xdp->data intact on the failure path so the helper can recycle
> the buffer; it clears the pointer afterward. On success, clear the
> pointer only after the skb has taken ownership of the buffer.
> 
> Observed on a real machine. Patch not yet tested on a real machine.
> 
> BUG: unable to handle page fault for address: ffc0e085fa000010
> PGD 0
> Oops: Oops: 0000 [#1] SMP NOPTI
> RIP: 0010:libeth_xdp_return_buff_slow+0x33/0x50 [libeth_xdp]
> Code: 53 48 89 fb f6 47 34 01 74 16 8b 47 30 48 8b 57 18 31 f6 48 8d bc 02 c0 fe ff ff e8 d7 fd ff ff 48 8b 3b e8 bf ed ff ff 31 d2 <48> 8b 78 10 48 89 c6 e8 61 fd ff ff 31 c0 48 89 03 5b e9 a1 3e 5b
> RSP: 0018:ff80ef514ccb7ba0 EFLAGS: 00010246
> RAX: ffc0e085fa000000 RBX: ff80ef514ccb7c20 RCX: 0000000000000000
> RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000080000000
> RBP: ff80ef514ccb7ca0 R08: 0000000000000246 R09: 0000000000000000
> R10: ffbe1c5fb6497e01 R11: 0000000000000003 R12: ff4ef6240d34a6a0
> R13: 0000000000000000 R14: ff4ef62bd9abe400 R15: 0000000000000536
> FS:  0000000000000000(0000) GS:ff4ef629f203f000(0000) knlGS:0000000000000000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: ffc0e085fa000010 CR3: 00000034082dd004 CR4: 0000000000771ef0
> PKRU: 55555554
> Call Trace:
>   <TASK>
>   ice_napi_poll+0xd6f/0xf10 [ice]
>   __napi_poll+0xbf/0x200
>   bpf_trampoline_6442499332+0x79/0x123
>   __napi_poll+0x5/0x200
>   net_rx_action+0x325/0x7c0
>   handle_softirqs+0xd3/0x270
>   run_ksoftirqd+0x25/0x30
>   smpboot_thread_fn+0xf3/0x220
>   kthread+0xfd/0x240
>   ret_from_fork+0x12e/0x190
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
> 
> Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
> Cc: stable@vger.kernel.org # 6.18+
> Signed-off-by: Frederick Lawler <fred@cloudflare.com>
As per recent process discussion, I'm taking this one directly
into the 'net' tree.

/P
