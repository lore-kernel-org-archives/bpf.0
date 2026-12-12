Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041623;
	b=HyZ4tOLeMOXOevmrWEV1Nei4mDjTHuZlP2jCj1mYyUdNkS+mFOWDY112QrNjy1aN++bO
	 TU2JcyeuD+2GrqJEEqo2xOu+VosSpBjYFFh9zIqsyswSaBNlZeuL4qLv9acS6DFbO48HY
	 OLPzeFSKUAqcO6V2u9aMuSmnoe+quHzZ7a+PZE1Wp8M3HM8K7iZ/XIIatND042jwTdSPX
	 bK0qRtTjbEHLOWT6UA6g85kHnaQjmprFLk65f3Mv8mZtmtQlQ+rCnAnyspYHnD7eONWdP
	 8dZkcIzmyxzFvhS29W2/smYdNT4lotsvWOJtX/2woTq5bGwdoO3bpKqSIDJNs82KbXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=EyR2BNG5YXmW8jNsFw+0zxj63ds8jHAnlJnt3w7WHl8=;
	b=rAJZG0xTI6znQdyobniBSlc5IHrPrinOQyJSKkj0HcUVqlaSDLVlf/SsnF4l6XnNKLag
	 XhnP60sRKUlE/mTHiS2NnxWfJ6tflCORWeILKx5FPidpRts7xbkhmP4cyGDv6+04R7OFB
	 +ARGEu1EPU9oVCTtPHfi5+1f3dbYKnR3H/3e5+aFfiXNAuQvPRqGKYToNDjgqiIPG1vPr
	 8X7QCCfqqil3K0Ek0MjLEeIVNw7wASveENxMjY5GmrFvc34i/jli68vHFMEhdOFsQLgu3
	 JS/3HObXjtWqvqvbi/264JDhRXoCUiAIEMGu+vz7BN0DEEaZawVXtNTBzEWq2nKBuGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADHFqsnm;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF02A606A325
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 02:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF02A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADHFqsnm
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce14f644f55so675369a12.3
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041622; x=1797646422; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EyR2BNG5YXmW8jNsFw+0zxj63ds8jHAnlJnt3w7WHl8=;
        b=ADHFqsnmRignFkVd99Gz45p+fIzCfCBQGxo6Yev9psxrz7TdTU29D45YOxYNJk/DWV
         ixDjKjuekqr1+1OthnX2y76dWE3eMHgs7ksc6VfXVbgm0MXUv2i+/IUxiLlJ07BC7nEp
         GfGAeZuWUSB8vdaFbuZ+7ATpR4eY83xclVteUfnofMFIJ+fNJJ/vmc5yoFaPIHyAvlYg
         pFpo5ic+/4YzHRKP2cGRHr/RJ43QsoyKgwpQsUl7zJzbgWjmGH8hzO1/E3cwgLMVKdpW
         zXb2LnCSme16O0Uc6hkd7e+QSSUdSl/q46dnk9D/dgQgEMRKa1CaL9oCrn0i6TIgwz1+
         u8iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041622; x=1797646422;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyR2BNG5YXmW8jNsFw+0zxj63ds8jHAnlJnt3w7WHl8=;
        b=UGUf0ivcGHXpcACdb7k3uy44c3gTFSv4pedjvNu8Undc3ZUD1likdvmde6Vvn9UxGP
         oRWkEcL5+AWQyPg7Vh9i3zcGW2zLH7MMmBdQv0CQTUhef8hHUDCIdRztw7HvuVJUhlqx
         C0RZLxg2iLjowlpGeuAolQ8kS+XuPmRsoJo4k+kGmjufcaBfj6u2BSZ9JkaDfquDttPj
         o051XcO26tjPx8aM0hAIcr1/OC7tBLT4Q1VtBDiCMixCHSyW2jRJf9f3vq3jX5S+18Bj
         kdJ/X8Qwwca2IMkCh87gktDx/I9dtbiB8nLqwqrUN3npZKoVgNB2vyhrTO7/A+nqvhYu
         9I0g==
X-Forwarded-Encrypted: i=1; AL+hErGm0rjq9uB5XXZiq5IOCZimMHPiXv6RvESTV0qZ5jsxWv0Hx/7xnxsxd7I3PZd/chlMfT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlWRzLMY1VfXJg/HXba7kY4lYjOYCvPCrzDFybIUq0nzY39Lvi
	8gaKiZ4io/MFw6tEILDPJNXgCp10kTrwavk9y3srwGjHfsstUWw5kgPK
X-Gm-Gg: AZFdTZcYvILZOhTqHJxZNktspssxTsHja1f1Uk2qtOQKS3hret7qQzFa8cc4Ng86JDT
	lNqHa/wQ6a+nyWaRzh3UcMF01cTXhxzE8sh+08vpB3hTgfG2X5GZvzym14YWqE/P2TewgzetKc0
	fRsxFyU9ddeUQopO8BZcS1fgcb9h3h5qRozjTDZYr/c4aH+b9WMY83Xp/xMQ600CcOL93d3NyJn
	/nNoGWaVuYR6XZstyzRepzZTq6cpgRt+Zqsh5rcO0FzRlvaW6Rfjl9aD39HY+WimGr8N0x7DJYd
	Y2hy6xwUDnqgRQSG7m4dUjBgTZU0BulP8pHuHZp7PsIMNf08YEVxb6PnlyPY6eqmFk5Jjxi31hl
	V9NvygmrNnyOfbgpY0hZTmDupPn3DETMqfI8dLIOI8ADNZyu0LLzqVv3yeAuVbLc/cPW8p7hAxK
	FNhpyY3J9Wq86sGqhzGBbvAUxodB2HkwJNoMQCoD7yIKGxfC10YShjJLbfflSfg2DQuq8ORDJ2F
	8iuQWf2DgUFVuuzIugS8RbbGtM+teFthTD8XA1/DQlloSXfV2D7b9DD3RvNAoOib9c7WuQxl4bq
	YNJ/lr7+LVjwKwD/7dsmugXPRz4IRylwvy347GYsBRnGoimgFA3Nk2fP4vOz98nA3ntMutmf7P4
	vT+S/HLom130zy1bm591ACFNmz1dFag0JB7TGYWvQxb+KEFuwb2fhjuM=
X-Received: by 2002:a17:90b:2e47:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b8ba01bebemr3143081a91.0.1797041621989;
        Fri, 11 Dec 2026 18:13:41 -0800 (PST)
Received: from localhost ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf504783sm5997678a91.13.2026.12.11.18.13.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 18:13:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 02:13:41 +0000
Message-Id: <DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com>
Cc: "Alice Mikityanska" <alice.kernel@fastmail.im>, <bpf@vger.kernel.org>,
 "Tariq Toukan" <tariqt@nvidia.com>, "Gal Pressman" <gal@nvidia.com>,
 <dtatulea@nvidia.com>, <noren@nvidia.com>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>, "Jakub
 Kicinski" <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 "Saeed Mahameed" <saeedm@nvidia.com>, <leonro@nvidia.com>, "Mark Bloch"
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-12-alexei.starovoitov@gmail.com> <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com> <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com> <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch>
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

On Fri, Dec 11, 2026 at 04:08 PM Andrew Lunn <andrew@lunn.ch> wrote:
>> things working. I recall few debates from the past where some
>> people argued strongly that it's impossible or very hard to do
>
> If it is hard to do, why do most new drivers actually do it correctly?

It's not hard to write. It's hard to test when code runs only when
an allocation fails.
I don't recall drivers adopting fail_malloc hooks.

> I don't see why a BPF NIC should be any different.

The recovery after ENOMEM is easy.
It's hard for the other failures. Like when the kernel cancels a bpf_nic op that
faults in the arena or spins for too long. The driver cannot unwind, and the state
of the card is unknown.
Such scenario doesn't exist in normal NIC, since fault there is a kernel crash,
but bpf_nic has to deal with it in a safer way,
so it resets the card and starts the driver again with old config.
There is no analogy to that in a traditional NIC.

