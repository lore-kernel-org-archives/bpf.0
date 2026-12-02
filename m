Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218687;
	b=WG7JyCkiO72C+SUyPHv2SI2XVDaYsEMRljDkVeUuW1jbqSI1auIQUTL8nqpbUP0E0zFs
	 H9xxuvcYLeqcyJk5qdOPKonp/Tbr+wo58UaLritZxadzDMcBL91vM3Rr4hlHRf32TUuQw
	 h8sEvoDxrSuN6mGYX7TTNM9lJsFbxrYXI96ydiWwj7mrYwQ8MW0aOc34u53lQCGy6MYrU
	 jD2DK6OB6cgRROJxhLL5CJoUjiSNXKUw7Ruy8HlF38VEGltRZ4Wg8sfyE+N2N70l7EguL
	 hcw5DArtxW4wpmFrAUYodwTSp4GWsKxZ+aYZCxMz8iQJPDI2UAt65/w2ODS9vobBZMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=bYDEqW4ghX8Z8Y02pDI2mG5AhTEZy1c9Z6PcyOJbQ7Q=;
	b=rDoHyLUfPfIehN2V9STguquMJc3JfB8FJSHqm6ZMkWWPiDq2wwiA/T5t/D/RMoZMk9er
	 RIj2z0TWUo6pStrJbU+3znUxx1HhqxiBdoaa81PU5bbRk3iAS1URG9AzFc+BRXTcmjoeo
	 I41lX2ZMVOMU36rddVymuiFgdxdmFG5GbyXDAY8HpUMG+I2phAsP2YBOGxD1cJV4tFmG2
	 VXk3gfDJjrNlbJ8qpp5OeTsxWHXYPGYBdBYDCubtrKbFH5yMfZodMVjXJdLxaZgGcSpUV
	 d4TkHY7HzypoTpgtPaTqeU8OS2q/23hqc+lXyaACRu3MWSMBnqof5ASnPpHls692phg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okuPdYg5;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E066A606A31A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 13:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E066A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okuPdYg5
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71af0656bedso7975047eaf.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 05:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796218686; x=1796823486; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYDEqW4ghX8Z8Y02pDI2mG5AhTEZy1c9Z6PcyOJbQ7Q=;
        b=okuPdYg5qXDnH2RCzjYcZpiebLup0Y/pqNyjXMHHhZHv0OYCPF+oQX6AKFPLnpuBcR
         Sbc68VaOiryGTlDZM9NsiYCwKWPFsIfh12kGF0QFY+DHMS+S9y8Bah6C9Vw0ES35YTc6
         waYxS+rw0Lu3kBqWvwBFmyQ8bYNYPTnNkPpABY6tXqgBFQP8CO5AzB1GTHJglrHexEWH
         tqPybxd2MSpp+6f/fx9WZH3nhr7bjsxqUVUrLI5gDFFKc8tcfr27C4VodUMfQAtvlSIH
         7bMgtlcj1Jeub+Z1U9Ujz9avGxi/Uf749vb3B8yDmX9Jo8D8OLQQ2WEY0BzPytMq+SK7
         mRdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218686; x=1796823486;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bYDEqW4ghX8Z8Y02pDI2mG5AhTEZy1c9Z6PcyOJbQ7Q=;
        b=sYjv/cSvtEVMIYAEvTgC8xpmoPw7nSDx++QFxhXpPPo5ycYwujwvj6kQRTwUrbYu39
         +i2hRaK7gXj2ucgCAskwICullsz6JhIM0mA9WQ/ka+PKjCjtLVYTI0znVqBExhLCry4+
         7YFRtCVij5KAv+o8OZbTUy5iES4O4pKzQvgsX1AkBkL13KftH2JhmTCiZbarZIITuE6f
         GavAjcjHyjq+tqWpi/qVnSJd5gFi2RaTJcEPYv0sDqhSItKtOws2QrTwXfofh3SIjj+/
         k3TTa7Uqudlqu9aDvRuE0kuHzfN+kOfuQLWnG9hci+3SES2AfU7kbAooBjMRwfpE+dSb
         IJ+w==
X-Forwarded-Encrypted: i=1; AL+hErF5MbHjtSMYlOvJTQGx/gtIX66enVPkN4RQb/fTkww7svd/7ekB2RNsiL/pq9WUof1V6VE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/oR1OUvTttpgUNk7LYjdMQ6AkAIoLHn8iIlqNRFxB8o5m7HJ0
	/QEeuQ19MW1EYGHuQda1GqqIkvo0h16QwVqUpqJ/CKwEZYKJGqy9AE8eDtfQoA==
X-Gm-Gg: AZFdTZfUEkuZHzVcw811Va2165nsI8baSAOjf4bqoPOXo7/5Zq7KmzSocw/NtSdMvXQ
	Sqg/0RxsxsCA5Zw6gkoBAd2NCzZTslzFS6y/pAfq521yMT2AjHNXcIoBWrt+pQm7Rw24JmHYqsD
	MZIVNOyvzNfaM1xPL8h5q+TuktJCUx1gO9YOHec2CNTxC6Bf9tFH5r4Gtl0zUyjFFt2kJbXFwYD
	pjncjlF5dL8OWsWplE3MNqWDLlhw+/j8DbwiP2HFFWUP8CgNKrLWfmOzffawCQ3/wAiYXmfIWqf
	JsFRWH05N5tYR5b7h9CyqA1R3j8AgunV1FBGRKtMJDM0rFoMa8u9mErD5RefRd7OH0XX9XrnzG9
	z5cTlu8oex/czqTebymaiPzS+5HgD3tInEumQwIjdueQu7sDy4cRX0xwWl5PLLV3Dzfi33fsFIj
	6297oluK8RSUci8z0pCQMWT1l0cgQwd8uRRritmYrpLHM/Y4Ll1bfIsQq5hVTJMaVXKHJeO3L+G
	WkMY6YuXnsdVdzw9JCcEBOZvWv2rlnWkLVtby5Dr8pROyJkA72gkVaoS9H6n9rimTiPh73DR+Kh
	N/YDHyConwzPsZNSF5JvxPTniAzKnsX1W5Lgl+ltYO9CfXMvx7WSTHnEE1Hhg6ZELCujqeHeca4
	qob/my5WpNUdLRxtLbwzhLL3MeVPc2tA8zg==
X-Received: by 2002:a05:6820:612:b0:71a:fec1:da41 with SMTP id 006d021491bc7-71b3945ba43mr36260046eaf.37.1796218215719;
        Wed, 02 Dec 2026 05:30:15 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b38015c51sm27981744eaf.3.2026.12.02.05.30.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 05:30:14 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 13:30:13 +0000
Message-Id: <DNAA7RLT27AR.KPCWOLENYXM0@gmail.com>
To: <anhnh.4work@gmail.com>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>
Cc: "John Fastabend" <john.fastabend@gmail.com>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Barret Rhoden" <brho@google.com>,
 <bpf@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: Drop the write-active count when a writable
 arena mapping closes
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261202-kbug-l1940-v1-1-1900cafbae10@gmail.com>
References: <20261202-kbug-l1940-v1-1-1900cafbae10@gmail.com>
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

On Tue, Dec 01, 2026 at 11:00 PM Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org> wrote:
> As a result, once an arena was mmap()ed with PROT_WRITE, map->writecnt
> stays elevated after munmap() and BPF_MAP_FREEZE on that arena fails
> with -EBUSY for the rest of the map's lifetime.

The count is off, but nothing is broken.
The freeze has no meaning for an arena.

pw-bot: cr
