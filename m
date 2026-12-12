Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111571;
	b=G/3C9g5kazmRzVoDDnQ9b3Hq51Aw3nKDQ1uZrRGDdKniKjVqFBFa1N5f6MiChJe2jhjK
	 b3eCwIzg3DHkOD+y/MQqvGNWX/fUo6n6EQ5Dm1+nIIvkcjzks/4VJi7vr91+1rbyBs4pc
	 Axs00LwdR2Lwy4M91KNhLiWDgs2mE1qzJ5i7apj2gRwG8vxemGYCZYFoFoUMyUgPQvx4k
	 mIYbptkDqC3Mth5zh6nbyB8PsoSPsKQ2aibaQk7GKN0yGAs8pBmDVOqvxuZRhKXzIIjQ7
	 G8V9XxPiheXVryeuk5veY3621Dy+fWgNWHDId4yaUbMEsRD+OcN0l589F4KD+mTXrSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FeGOi62Hzju2/gJMK1cETmWlgFFXLH/wbqaUyec6W6A=;
	b=0m/0OSSLIfKd+tKmjgw6AOT1KiMOMU/B6faE/MvQceTarW8Sd9oJpogyTLev7BZh5ICc
	 h3fu203khTRznsZeiuObY55Gk//zFEHksRDIm+VxBWA7qRq3B+fSwdPLzno7HSWJ9g83Y
	 0wJN9p6h/sO4f+GDtsg6Gui+N/1c27s63H2RzGcX9sn74YwqP0zZByNRPQgkYviuu7hoc
	 8n8AEl5AbcEs/YX4doU9Rd3vDpD7KlYW3S6wJrtPU/wpQtIrMW8gh/YsP36JCNx1pzy+o
	 YPy1U2DLpw7mApv5XqfnZ3S04C1fAIdK1lNH6qMnwhy0p8g2hfLAfizzbbbhuJPK0lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=lyLtyAsC;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76F0606A31D
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 21:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C76F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=lyLtyAsC
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1102216f8f.2
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 13:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797111569; x=1797716369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FeGOi62Hzju2/gJMK1cETmWlgFFXLH/wbqaUyec6W6A=;
        b=lyLtyAsCUb2Z4+ys0mRObmDh813stl6NnmWf7e3dN8FzMaBghzsLHLHGDTDC7AA+FY
         UnZTSqG/d5GhtJZwWNfpGH/T6oZwtOq2daZvIVJjtIkiSwRc2jDv+WIWXvTw/2rJ/lVc
         gnzzk/+0hJJ4aEFituVYSypGsgbKj4QzbM/Zcy9+kVFJfEO2eOZf1V99Ft+gquLYvS4V
         LwM2UnKKQPF7opnzAdptF3lQJTVBCjGrPPjo3ljxPe1bLHKN5wbk6wixB15EjA3PgTQf
         xDkKvuXYliG3QnmLnUBSRnZk9D9f0ZjaGd2UqyCy1MLI9hH/mct6JtpPDkg4WB7zWh2+
         ByIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797111569; x=1797716369;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeGOi62Hzju2/gJMK1cETmWlgFFXLH/wbqaUyec6W6A=;
        b=v3xmS4BD+o2yFJpiGEe1zm0453EnUNADYh87HP4mYhWw9OHRcNEDUxgqaZ6GBpN35r
         oGWMlQ9ZaLODd0XO3/XxYm7NES8XNsA12bp1hL6DnNNwVEG92ZukTnWnUUAeR7NMFYR6
         BXybI32HzBRGcapMp1BAqDR6FLlW5xvfCKudovJcxgUgTLHYHIDnv4RXuURpiYFi/BuY
         3ixfKB7o91S2/vdNPFCYaxYfLXuBOKa98kdfhH6pEf4OmkrHCDVR1sU3aWWFcztxt5Y8
         UJlyQV43iKXxaAfwdSNDfOY8CKlqMD9FBSqTrKQXTas1qc5kNF1CUYjYRKKqDV3IAN7l
         ETug==
X-Forwarded-Encrypted: i=1; AL+hErGxMbeMwCnhn9E4fH3BaN0G64HQLeVSC3JLKKfdpHoZEjnsUe0RzSPGU9YauY+PnIAFylY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZx9UxGxhVjYZvyGbI++6Tu1Va05yIr2y0Pdo4thpjQRYR0/Z7
	Fe+RnVZ9WHQW1q/6JotGhRLQFKv1WDSOGYOTrMXkhsAtQjyzQNJNbeA3ixUB7/tzQ+E=
X-Gm-Gg: AZFdTZc9z2Cu5wBuyPvQnLSD3fJ7wep73e2HJxkKzPGig9zDesXumcsY2PL9YfDO8Mx
	HecvCBtK94l7ylAYgfgQlgPrWohjxPkYVFCapGZPMurFIJaH+6Y17FWxb2euW5YuT952NX4YtTQ
	b8ceNim4DKV8nkKEIxdeOa9Cp4wUgisbuo6BBXSUMVndS8H3DiTECK3Tk3ME834JgQjUEzTLC99
	l9bdY7XMV/hZVkA+A8cuV5AJREiOvOjgDOD84OrrQsNjy9olT2WNYnA1L9uGExu3pEykk5XkpE8
	2vWZNEerBxDpwSJ69hShky0HgiuFSHJYSBVz6O5gs4/GjAcOMvSePv7x8u4QHQDzIikvp1fdXiO
	SWaWaxeiEWXv1iydWvMigZf11S1+3usSVr7Z/NE07P4dCw3sia53YIR8NZt9POBq31SgP5XGR72
	gX4/Y7YJeFSmosm8LcN3SAqeniE2qssgbOOgDY0WYbg/L+nm5Qg1CPYjsxFaoGaG11NxMk1m2Xj
	wkSClWcI0uF9EAPmexvZL98A5kypwZ//YDttH4NTZW+r4OvVx+HHB4CKxod6MNxc/8BLhdUhbCZ
	UbL6yaTKMoVuxrOw3mfPwVPQSfxPiYaubcKM5piMfHU5UaCIZDoWytl0OFk=
X-Received: by 2002:a05:6000:1a8f:b0:4d4:1345:611c with SMTP id ffacd0b85a97d-4e555142dffmr3376892f8f.2.1797111569191;
        Sat, 12 Dec 2026 13:39:29 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61b3ff5f4sm819396f8f.13.2026.12.12.13.39.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 13:39:28 -0800 (PST)
Message-ID: <f6bf778d-0dc4-47c9-95c9-0d0ef48fcf33@blackwall.org>
Date: Sat, 12 Dec 2026 23:39:27 +0200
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
Subject: Re: [PATCH bpf-next 02/15] net: track XDP activity through the
 installed program
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-3-razor@blackwall.org>
 <DNI7Q9JEWZ0N.2N99E4SQKRC0C@gmail.com>
 <d531f323-f2b3-4f7a-8fc8-579b433bb745@blackwall.org>
 <ae4fe65c-5c7f-4165-934a-93243ed16d7b@blackwall.org>
 <DNIXKCSQJXEM.289WHLVGSEZWD@gmail.com>
 <37fb0dbb-a3f3-48d5-94fe-3359ab88acbf@blackwall.org>
 <DNJ2JIZMMP5E.1HS37R8WKPWRD@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNJ2JIZMMP5E.1HS37R8WKPWRD@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/2026 23:23, Alexei Starovoitov wrote:
> Well, can you just move them to a different spot, so they don't overlap?

duh sorry, I was definitely wrong earlier and on second look the conflict is actually avoidable.
I had only looked at moving the new code around and missed that keeping  dev_xdp_install
itself untouched is enough. In v2 it stays where it is - static and with its signature
unchanged and only gains an early return after the device checks when it is called without a driver
callback. The set now merges with net-next without conflicts and v2 will have it.

I'll rebase, re-test and send it out tomorrow.

Sorry for the noise, somehow I missed that it could be resolved earlier.

Thanks,
  Nik

