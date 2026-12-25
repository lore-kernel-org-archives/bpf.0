Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209970;
	b=mNfDVMJM9FXxCbC+FW+X9Ix965aPckLsT74ocCEQeEfIF7zFYEslG+lnsJ1eS/EyJkKm
	 1R8/CgSv36cRytkgPCH9XoGPzPCrL/6agQfiZUjgnFk/wHmC8EK7v5VTTCAu3LTYuaSb2
	 LtMJjNvwcEvx0iJG/sBeMPFP+tCAXpb0O3sQ9+HGbex6RSQQuDh+hvkqPiLVboHlezJ/r
	 NLRatGTK5E8z/q5orMFdg/SqF1fZVKLif3zruqkVEsQygQMHf9MO2RgklbdV3rCWXgToN
	 JUpZB1buSiF5+AHl/6VMX/cDm9OFqngAX2d0yLIxVYQ2TlnbXH28YjGVFoKQVV6kjwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GtS2e4ZkjxB1BTI76kTN+G0AiM1IosWzX/11/mzTYng=;
	b=Jm4DN2UWyYjYRyG1P02ZMCGKWw8OITSU6o3m/44HPm6EHyiEbl/U+2MrxzDVD4KdXJXc
	 WjOrj54XF+NSpUm/Ji57CJOA4ys0rLhkB/EiIxbeLXv0HADmveImSAKuu5tujoDHHsYGq
	 n2rhMDxdDUwjIqVSKI1YhiBfFGHMxqUzykZpPvWfVnN4urRUMWnVlERT4+bZ+e6En/Ht/
	 spFmV6BPSMhQw7nQaL5k/ofzKKuvJaSTtARG+wjbNubvmuut/aYrO5c1Wqa3wDtpQdGRa
	 /KHlK29Wf+vPIArkVj8nmlYBt88CzT8LRnq6uOKS+b2Xl/MH8NLZ96zUEOzUYPBj0+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=kcr7i8Hp;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19544606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 14:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19544606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=kcr7i8Hp
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so28781465e9.2
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 06:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209968; x=1798814768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GtS2e4ZkjxB1BTI76kTN+G0AiM1IosWzX/11/mzTYng=;
        b=kcr7i8HpHlfwgw+mDYyCsD5jKHthjcPsbn7w2ZTh1FNWAJi2DgqMYpXexTewPFwaF2
         MTAUbpSEU9C0ASqGHcfhuJbwQZ1FbdNEhXtz6XU+5ITK4uAHUN8YNFhoMJ3ztpTMgaPL
         M9Xag1j4nXqjyksHu/IUKQ4cH2x/m1C3wiD/JgXQPDk70NGN0/j6JYeAiTUYODpH02oZ
         bBeUe6OptgkPHSH3kNQSQIksklIn6kW7qH+JyCFUYbqfL9+8ShxdcYrxxf3FXUCYXn8d
         lW/H2ed8Y/dRaQVQBF70ET+6JPxJmLlGgMl65ef9kLnXrjsCbPIAlrzGR79mOMUyJuoQ
         QYUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209968; x=1798814768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GtS2e4ZkjxB1BTI76kTN+G0AiM1IosWzX/11/mzTYng=;
        b=fMOYxQodzj9BQxfo10MSkrLlaIRPKJOLEf/9ljB2CNGgIwClbJZq/umwl+UAkghrfP
         wbuUxmE5fs9nhCY5nGMAVsJIp9X8+Oitf0Jr3uhkghYbL6h9twBmSoYmjnzGuplX+9G+
         ALKefFlcVqj/BrrQKGKGDA9bPJCzY/HNAaK9uNvgqzZIC162+ZhajHJxb5zyIMwATUeV
         rqzlUHJNsqaMxzmWnreR54t5mxMjmNKMDvgSJ22m9bxIEVVFXs9eNIt7t1qp682YfWVe
         FNGe3ba5lOoxM1d9HolkhE+P8HebFhruzSsBW2vWAnYcj48yxpzbIP9uG4nC7TVjOut4
         UEEA==
X-Gm-Message-State: AB4q+uGKlq1QKwk2ZoBMdLzCIl2pTEmBibHyGTfvx1bRs3NtkduBztNm
	i4NjhbuCUR+LnG60Bgm6VxN8AoWnkvQs8bcbQ3qVkv+eajcMauDrjbxQciRiNZFqE6+F
X-Gm-Gg: AZFdTZfH64JIcDpvAehShykItUM441i8bM6jNdCYTPBiEOvuPm71cv5/hmHJfUvRRnW
	jiTT4zCyGQHvOsUGfJLPh2jtgormJ+suxPl+O/O6FdhwT/TWv68+yMypecJnkqWtf0CSxhQX1E1
	bPIuAMgrXtTf5N0gImw69YRfsXfIpvKniK7uIqqw8u3gxlNbSKfVwByN05R+M3Vmoegc48Q/Ui2
	0ux70AyakXKMO7ngx1jB5ORGonnc/o8OYeUK1SskKZwe6H9X6EodtwFN+F7ud5GmcrD2DWSUgdx
	hePkBiQGGkUlir5CZ07uWeRHKzK+5uz06OfsSUb2snuHba/q2fhJfkHOuiiwkNZ2Uy6iRiUI4xy
	Hgwl37O5PNiBYZYP4Qw1zt/XLQ0jmBGG/1HxKoMP1JMBqtULtpvRCT82SkC9O2R5hEJRgDrblUU
	ReW8FD/dUkLCkTEuCo0n4jQojIrZ6/vKyXVR5kSW+90PP5LYmQTOsK+pxQhUv7ZDPjrTv1ErbWA
	uOMwWDPWWgYtIlsjA/jE3llFjQe7tJdgut2bp1i3zkS1NLaofnxR79nFPVJ2/ZEO1OU0l34+v/K
	J8GcLWKLMTK0+Irveqb8PjeyN7gAyqn0l+/WmA8QoRX818rROx7QswtinJE8KyXzCAmGkjjexLa
	la7nfp3bSxf11/mLfj7tbU1NAeTRCgEwHveylExDjJIA2JYyNBAO773J9kLg5LtT5ZnTDRiQsNz
	Q7y50ZmKI7MzEM+jv8dY6/OQXEDGVJKf85zPSQ3ibf+2c99JDLK13Tmt5ZIA==
X-Received: by 2002:a05:600c:4684:b0:4bd:9135:5a95 with SMTP id 5b1f17b1804b1-4bdcf85c88dmr213540405e9.2.1798209968601;
        Fri, 25 Dec 2026 06:46:08 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm474751405e9.14.2026.12.25.06.46.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:46:08 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	martin.lau@kernel.org,
	mason@kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH bpf-next 11/15] bpf: Track the length of the packet in the equations
Date: Fri, 25 Dec 2026 15:46:06 +0100
Message-ID: <20261225144606.26725-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <a1785c8ea42630eb4d32cffbe553684b339a489528e7100d74c8d0af5cf55e55@mail.kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-12-sebastian@sebastiandrazsky.com> <a1785c8ea42630eb4d32cffbe553684b339a489528e7100d74c8d0af5cf55e55@mail.kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 25 Dec 2026, bot+bpf-ci@kernel.org wrote:
> Can this BUILD_BUG_ON() break the build on valid configurations?

Yes, it can. v2 does not have it. If KMALLOC_MAX_SIZE allows packets that
are longer than MAX_PKT_LEN, the verifier does not track the length there,
and programs load as they do without this patch.

> Alternatively, could MAX_PKT_LEN be derived from
> KMALLOC_MAX_SIZE?

That would not help the programs: MAX_PKT_LEN is BPF_MAX_VAR_OFF - 1, and
no pointer can have a larger variable offset.
