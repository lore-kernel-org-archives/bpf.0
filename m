Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272726;
	b=utAKU640gB5RVnNrit+4U2UhKP3mgFK/epAYKK6WEnfYTLfuP1sa39E9pMCGWT14bYU9
	 gjCWp4bKKrlkjq/rHMu6CzbWMCQ6gTipIPzWnt/1YYk4s4f5uFzv1MfI9QbUmhACZ7ifL
	 9GfEj3uA20W77FWyrHQkiFtW78ZQt1kyHvRDdnePNdds4QKpKDFjBhFbkCzy0vP+v1peo
	 t2Y1zqnYbrUsNxZTRZo7Ugovm14yhQ1ete9qhMr+7L3bg46UyrsvV3bD7BnNJwxT4q2j4
	 7gt5UjrLa/FiXzUS1YVD6+8V/MrzFJ8IOvNUmaMYS0XKDfRFZSoxBlAynlyooTJgG7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
	b=NgZBxpqj/IlRq2wTsmcVHqNU4j+Ns6QnW39h1b5RbXh6e0+vwb78zSqWiqQHfug5X8am
	 0uPGBxLRlgn85FkHUbrxkHEtVHkGA+lsswm2tg+ODJc9Dx9b1+jnTQWapPr5c2f3uMCZk
	 +kplTdmYUrr4CP78nAd+b0V+X/nA20/f36h0FM+wEbU5uqMBW0ZElnYsQfviZ8pHa5P7Z
	 9hWJK+4UETdyaqKC4HsW3tDYXgaqSW2ZXTNcB2MWRls9ENRXvcpwEE/uH9aAtbG4IYcX2
	 aTtAPKzAMICkVUrbQc9k509KLdQ0Ds49D/ah0154/9I0+1B2XRPlz+gbxy9wJU0LeeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Djg9Ytvy;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD68606A321
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 18:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD68606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Djg9Ytvy
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f04824c47bso11326985ad.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 10:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272726; x=1797877526; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
        b=Djg9YtvyCibzjlpdXaxtdeCc1Ef4IymDDXSg26MgFijbX5zUlqyJzSmDTIJ/wWek+w
         WecHiomGaYN4BiZuXsdONh+yeyzbUO3v5IQgN+W/9FfMTKcgSKi9NbnTv/lLxHbn4uaE
         fekzZOQ2IiKxsXPTcTUt4xmBpR7fHdWvVdVtJ8U0B1c735ScwP5H0R/TYsoxku8FvR+6
         pNIWfR6D0mKE0lXBK4u0p12YGQnZMgwoLBcL5UNUDtPP5/Z6yv0ZOUVQwXzNVd651jW1
         zHQiwegwKCN7AXi7KrD2YykUrqvmNRBnzKww4rmCxoekf4GEn9XnVBZbYsys9JVWzpVK
         GQgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272726; x=1797877526;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
        b=xXS1FGw53SyxBcHMT2Y1P/R+snzrU+dhKENPQ2pvtn3eYJ+xQHFp+qOQ0OyRThOyn7
         yEcZ8Ft1v7S2BS+VzjB5ZjV5wNAhW8kpxWZCRwS7SroiDcM9mQpI+A0KwZVuab5EJBoK
         tWZIOXvRMJUYWfxbNwlqEYwH9ZKhONwD8wYUC488Vkk6taOn1PPOdIPIFuSggPoRiGFl
         mK6ZaQIYkfbsDhI1fE95PBexyJb/bfhU1Ndh0duTgIj/NtXzhJcKuzrks+LcHWcKBm2F
         XJM3J0EBfYVusqEdLL/pPmX5L4D8/m52uVShagrNUVecpbxBNdJASJRdZoHgxKlmQEwn
         HIog==
X-Forwarded-Encrypted: i=1; AL+hErFez0vQFCWnQrdJRAoCg1ItrmAh79Ns+76M12vLOLA5Fc2HlzMy8QwRoG51xEqr2c9v+7M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bEu0GBQTSUzrxI37oVgJ0PkYVcX2K9SRT1fB3AWN7KezWs4nc
	AuBuQNQ/VTQW/qAXDuua4vseYxh0nAObMzZpmWkHK6IgwVJdt5b8J1nz
X-Gm-Gg: AZFdTZdhSkpaeoQANIrjACA2CvH5IE6mUfmP7bim4OVY9y65B/oYmfE76TsLO5hCos5
	Fx7tJjKwi0EM43D3nB4UINdXXPR4c18/6lqbZcKn2fQYA59/XU23OiO62qwLEbK6NyXyvf6XK3b
	C8HFG1ER7lmcQTT1HvWiR2TecSTjETUdkBOLtDX5atcj/5KA7axtoFkF3lqkMUSIVL7/WpBQ/+d
	dgZO0C6khqrrK4jgVAhB6xd8+Uh4mHOnjreZikVLKva7VVJXZt+kWe7KtkjnJAnQpynSCzlX9Jg
	Y47tiDn1OpDrtRSSnwdd/mFsphAVcauvU+YRIz9fPWa8tayHrLToPGP+h51f2JLhyH66eBMZQci
	S0bQKN6kFrTc4UI/en9rG6mp81EEP6jp6HvgISH1qdlg+8Xh7HO7r+ImTSyu7nOnyXoRFFVVvwz
	qhvfi99NzizONOgEBiR1LPlozyyMMo5ykGLPFhEbI7nvJM4nxAazzfc1xkVXgndRC3DEYKKhooQ
	JgVAoM0Vk8yfIoBDlsRZ+H9BC1QkbW3tuRTOj/S1lvlx5Em9iIZF5Uv2Sr137GIgUD27m4T/KD1
	fn7wY7LY6hzQlxiKQUMJ44+NQMLRBMoi5ca4SAYcQr7VlF6iaEFSF66Ik3Tj8ccoYVTiV5A0rwv
	9FykZJafLn7vQMIReElMKRK++2htTQYYqcVXo07L+mHVq+/dLsrmNgKQpnX39SQ==
X-Received: by 2002:a05:6a21:2d98:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-42341815de5mr6873212637.43.1797272725864;
        Mon, 14 Dec 2026 10:25:25 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:25 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH v2 34/43] mm/damon/lru_sort: Initialise the stub
 access pattern at boot
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156668.65.8932680672245043091.b4-reply@b4>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Ard Biesheuvel <ardb@kernel.org>, 
 bpf@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
 damon@lists.linux.dev, "David Hildenbrand (Arm)" <david@kernel.org>, 
 Eric Curtin <eric.curtin@docker.com>, 
 Greg Marsden <greg.marsden@oracle.com>, Guo Ren <guoren@kernel.org>, 
 Ivan Ivanov <ivan.ivanov@suse.com>, Kalesh Singh <kaleshsingh@google.com>, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-riscv@lists.infradead.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Miroslav Benes <mbenes@suse.cz>, Matthias Brugger <mbrugger@suse.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
 Ryan Roberts <ryan.roberts@arm.com>, SJ Park <sj@kernel.org>, 
 Vlastimil Babka <vbabka@suse.cz>, Will Deacon <will@kernel.org>
In-Reply-To: <20261201015240.1017259-35-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <20261201015240.1017259-35-ericcurtin17@gmail.com>
X-Mailer: b4 0.16.0

Hi Eric and Ryan,

On Tue, 01 Dec 2026 01:52:06 +0000 Eric Curtin wrote:

> Define the pattern with DEFINE_GLOBAL_PAGE_SIZE_VAR(), which keeps the
> plain initialiser for a fixed page size and otherwise fills it in once
> the page size is known at boot.

The DAMON change looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
