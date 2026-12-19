Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797698536;
	b=W9L9y5nrdtSalZ17lwW70ujLbyWFfkypuTmOS/bT2Cb8dOZwOe5vFi2Wl6etVSTFwxLo
	 K64Z4Ik9SM401ute56moJaC8f1WsZqtaLmE0OZlDN72aUjlqGTRBSfRf39F5ky2pYmeVt
	 FaWogKnlMkHgQd7nIcBEkyBjPkqQb0sM0B5AfPm5xc5hBwv2CzXh6lGuHmMlpveVCEn52
	 VKBQISQFRteyqISqBHhTaStSpb5+aF2nqi7grlAUBUyoZrzY4ROYnLogB9vauLhX1CbdZ
	 /Et6P62ZOlTAkW8IiYfiyTrT4v5k+nmb6UoL+4p6ML+jPZuxuF0D6DKCvcDNZowOQ7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=tN6xu6ArEhN7QlB9mYhucnY5DqCYe47tpIEL81jiwzo=;
	b=yNI9IG8ekGhL6V18QZvVc8Zn/icT1U8pvtuH1ZeGJHVVu+rwMA7zAsuUb3XLrAjbl3cO
	 EZ7d52U4+abzO4dNMEIWDJKUUJdF+Xa76mswePkNx7awjvh9FujGsiG0CUoOXEfhHpfaU
	 NcA3sqe6d3813BhwAsXpzRNx0L5FZcsBVRhOh++fPZliFO5nUMKEGWDYQaE6qh6rfEQiE
	 Ll9Izcf4BczQNeCYvK4aipbghQH0sSoA7lvrt8e/N3P4QorAu6F6VZzA6dOTQCzzO2nPv
	 tD4ODEMSHbFV/lpabyyT06UX5r8X+6mpgi03DG6rJ0k+KQEuHAQTyayGZLN6zNxv7TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPN8Ffb3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.73
Received: from mail-wr2-f9.google.com (mail-wr2-f9.google.com [74.125.225.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1F4606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 16:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1F4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPN8Ffb3
Received: by mail-wr2-f9.google.com with SMTP id ffacd0b85a97d-4ef8289ab98so26511f8f.0
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 08:42:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797698534; cv=none;
        d=google.com; s=arc-20260327;
        b=I/OZhkqfx/U5BLY036574fF9XBforEhzwjPDOvRnwAlyEzmVQtRT9iD1AAmLgIKoTQ
         siJ8vEtprUk6Q5jc8ZJ5RxJSgjbiQET0TpV31Jltw01kdj7CfEuNuE9LGEXzFfp1VRFu
         Lqx5VmGsDuDeZhEvArur8aY6/WSw5k2IbWWpRiIMn86/XE9eOfhg08YxM7BvJkatdkpK
         23s/UyiDesbAai60SXy+qi15oiBZEo2xy7+u8dfakRU11tQDlgqKe2XOObEXcNG/Eb1F
         6Hyf2aEiXplAS+jcZs8MlwrF/3Ytu/UtbLa4zlE3ctOp9u91+V4T1/uqs0DzQyyoSkcm
         97Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tN6xu6ArEhN7QlB9mYhucnY5DqCYe47tpIEL81jiwzo=;
        fh=Evvo0KE8LA5bZchsj2bXTLDs8W48grNVEGcg6CghEIs=;
        b=RIoqXKXwsAnBRrCEXnnBV6TKVeFViUhQVd3/x0wiWSnOmHnl9rRbOeAmtDZu737pM/
         NhZQIPgUNXV4xBFd4JICe36SgjM0Xk6SQsPz3KlncmtrC0KfviImkOWm5cc9H2mW9r3O
         OtKXbAnvTDZ8YN30D92zAMkNhheJ7zP7duv6/QgY/hM50xWgN0l7b9wZNSHv/tZGdbna
         uGn7ibeO6QpxdmkBTanC07GOj/Y6mo9U+D5NFnZNdHGICctv/8CzL29Vz6rdQeZN8fD2
         KIF4ddqYS77rPwo/evbwjua6N8vfVyz0XtTFgvh+9hD4sj91Y5DfibD6yBQuqLGJJbOK
         VO8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698534; x=1798303334; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tN6xu6ArEhN7QlB9mYhucnY5DqCYe47tpIEL81jiwzo=;
        b=GPN8Ffb3Lhe4ZuOc5XXdDahhF7nPrBfIpRszhl2ma2C2X6M0KbzJeHPSKPrJAOVpRC
         XYgAxqauUOxY1eOun3oZerAAsVC4axDsuv+a6E7XmibdSuWrHcUJNPhx1/xWkrVjcha+
         jzGrw0xZVHAM/Ckfr9SdRolpnW/Oz+3iSZEUB0T+CYkqVn7WOQK7LGL8SXqrFQTF93om
         mMoizLgmqsX18q4Ob92rioDNMQMD9IWjE4zhW2jsiTPBXGLS23SeSRAcyewLV8uaCrPD
         LnpX1R29zgQ4LmEQPQbcRPiJECYHkqnIMkrvgPK6Z0SPzhdnFyCnqcvnLQamwUe5pfD5
         Iu7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698534; x=1798303334;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tN6xu6ArEhN7QlB9mYhucnY5DqCYe47tpIEL81jiwzo=;
        b=c2o6+lm66NfKiaspmrECzkMxMuUAcbJHNdQTQ5ntHSr0n73obKsjQ6JAqUemvDE7E1
         pB95oQZS+3JRTdqq97ipodTgsgqsOf9l497pCDBv3PbKiyp18uG2rlimWX5ZADTwx9vX
         jTNmSlNQFle8WT7OVKpwav93pH9a2VP4OTANAAXXY1DXBhCIH7/G3A0xsyTf0ncMbFws
         7HI/V42+ttSH1IpMg8wbxrN/7fZxcODTHCqO1Zxh/lywFefcUsBYPS/4lJL71/S6nHFh
         3O2i2V8rC+gvyeSD6yHStdH1brQal1aOVfyInzJjvs1TwtvLit33EQquWWAH0ViIbHEI
         9rXg==
X-Gm-Message-State: AB4q+uFgz1eYqjtaPV05WOZEVek7tgKAKKmcBmnruwDtOr8VHeV3cL23
	xPr9djZiHt8sQQXyE4WRNlLU3nl8u4D2YywgoBCEck3ZzwUY7zsOs/Hzq4gkSz1oKKj3MF1AqQI
	tf0zLlAuM2wxctCxpmYZpk7Sb/qy/J9CNgoZZ
X-Gm-Gg: AZFdTZe1Ubb8Mha0F2u4Ff6zY1q4fps8Bm0AXhi7z6AYV5a72Yyp7WvwCkB/cPeu5+x
	PxBpPrTYPD+IwlxRKURIhPbbjbF6HDzDAQ/WFIS7oAvjuIeB3rcb0i0J9wPSaOQtK6E422W8cU+
	vaqe8dIHg5lzxAI43nrDzBWobH7tBWkNIdIcJ1SZ0TKJPFQHPVJteL8CsWRHPqO7t99ZAEOgrap
	+bZNfbiO2pHNUJlCwQ352Rfy1RscssQyB2yAuK834LThxA2P07TyRVB86dU2wFqcPjfBCpGukMq
	GY1zEEaLEM6htqBZVSJ8c00a7Q5bzPWEPEAzDeuq2svcnLo73Ieyc5cnh2vghA5XL2JSR6xEnCt
	zAbxHwS8PDJ8BC7gAdXLo051uL8FUCdIeH+TBK/tLXSeHq8WMCoxIXPMvN4tVJnkmzv8ndHABAB
	oDchroxa2Y9gS1WjOk/CtwyhEqw8mUTvo8b4d8eER3dGZrh2vEjoVnTyQlR81zBJ2G6M5tjIpWn
	iRwRWrhwRXCgLZ/qlxH/je8mvAnYGmGgRIvsw==
X-Received: by 2002:a5d:6f18:0:b0:4bf:2f54:8389 with SMTP id
 ffacd0b85a97d-4eee1322fe5mr3770326f8f.9.1797698534412; Sat, 19 Dec 2026
 08:42:14 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219160616.2099464-1-m202672221@hust.edu.cn>
In-Reply-To: <20261219160616.2099464-1-m202672221@hust.edu.cn>
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Date: Sat, 19 Dec 2026 17:41:38 +0100
X-Gm-Features: Aa3M54pc-DAKIm0G3S2c7fSe0AKulPBwKsyQMvki1HXt5SkUPWOipUrpObpWu1o
Message-ID: <CAP01T764PDbqkHHAy+3H_mcn9Jnbrc5KS4yCGbxk=fU387SL0g@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 0/2] Free BPF graph roots without taking the
 object lock
To: Quan Sun <m202672221@hust.edu.cn>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 19 Dec 2026 at 17:06, Quan Sun <m202672221@hust.edu.cn> wrote:
>
> BPF list heads and rbtree roots can use a resilient spin lock, but
> bpf_obj_free_fields() looks for a regular spin lock when it frees them.
> If the object has only a resilient lock, cleanup skips both roots. The
> containers leak their references, and nodes that survive teardown still
> point to their old owners.
>
> Patch 1 drains both containers without taking the lock once BPF programs
> can no longer access the roots. Patch 2 adds a selftest that inserts a
> surviving node into a new list and rbtree.
>
> ---
> Changes in v4:
> - Split the selftest into a separate patch (Kumar Kartikeya Dwivedi)
> - Link to v3: https://patch.msgid.link/20261218105201.1446236-1-m202672221@hust.edu.cn
>
> Quan Sun (2):
>   bpf: Free graph roots without taking the object lock
>   selftests/bpf: Test graph root teardown with a resilient spin lock
>

It appears that this time, you forgot to send the actual patches. I
only see the cover letter on the list.
