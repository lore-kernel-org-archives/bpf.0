Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531989;
	b=ANRg+8MfBrA36bWx0wHcdx+hV1VrJS5YL1In9IO14TtaE/hD8uPmXoSgpPuNu7AXebV8
	 U75pLoSo8TcgwXrNjpw3vOG0eF6fcLXH3ngKy+r0i1BVr9lxB/jkwurbBi5Oo/TxC1yAO
	 SynW966KTISixdwGQi1LBR64bLFI3LMl1E55hOADsTdEEZczfmfbsevjwEO1kJwBW+tSV
	 EawcEHu1VEJByC4LL7iWBmOo/C1isHZsjpTmWbOHA05vXIi9YePTZPubDrLJy6bSC0iso
	 BlLXgBKsQ+manf1ecbrzQiEfg/49pAsKMv8ZuZjFZSRxvHIR8gCHBgulgpyTZeu2dRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=o7/n8sp6XONQmFz0IeEhep1YWK1/HUmLfiBkUCMAkM8=;
	b=MoZ1z+0hXEpYYLCTXGNT3Fj6YeU3wBFNsR7mZsjY1y+aawMHPQqLi+no66ogVGxyfu8+
	 LHVWf2UiR/kCJWg7E0mHSb2ST5nVT3/UnMjqWGLtN6RXjP25hwNy6gG0F9EjH3hIX4KgJ
	 i7RHOAdMyRNXzhuPp3UDYLoZZFJEfLnFR0GMY6WYMdUhr/bDjnKkRrFmci072TClapMB4
	 BWsy1SOTKPNnZrUMOZm9Jlm9vWmlEJdzb0yEfOQaggMagnPJqF0ACydsJtVUIWpdoka+c
	 3qRqi7+9vrIxgazFc3rq1b+wEsOUHA2KvdFgcWlwdzFQCgkIXccZ76TvIVmfojP1QOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwRjMsfb;
	arc=none smtp.remote-ip=74.125.230.192
Received: from mail-qk2-f0.google.com (mail-qk2-f0.google.com [74.125.230.192])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EF8606A323
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90EF8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwRjMsfb
Received: by mail-qk2-f0.google.com with SMTP id af79cd13be357-94b3dc2a05aso33099585a.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531988; x=1798136788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o7/n8sp6XONQmFz0IeEhep1YWK1/HUmLfiBkUCMAkM8=;
        b=wwRjMsfbgfsWmYy58k669gloG6fjhPLumas2dlhMDwhg6T092wJI1tqOPOdgxyIACC
         1iEt4tv5xJiEe8PzXBUcXuqyfGaAQfy7hTH4WXJxXpI7TwZZmfSX9VngdeHU4+YAnzFs
         3UgB0B1oXuq7SAiD2Kmu7sw2YjgDdhvssUC7tO2kdf+Qag4dYWRodSUKtJH3s5QVc3ru
         5AEWvnNMWB6L/ZZBIj1qxPqgBKe/+ao/wgQ5xrLbiwLC11QKhOvuqS56NApF5NGXx5sv
         hF0hFNtq4ac2dNtplkAnN90ZiGoWVC6QnhhAf66Qo4Kr0zk7XrdlUmPyu1o7Iuc2JBHx
         Q+GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531988; x=1798136788;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o7/n8sp6XONQmFz0IeEhep1YWK1/HUmLfiBkUCMAkM8=;
        b=w4Bt/Ne20tsPJ//+X7swnYZSL9JP/776juUPD9zy4w7StskHxiu8Ur4miwFJc0E7Dz
         2NptAXDIkKyZ8eoGiQWH1q56xP9mfqalYeJLRb38RXeFFqIxmpt3DqHnEZhE7YWQAM19
         p2IczLpS0MWVDj4M/gnvBNGnj9W/t19QFWj62xHOp3pJbaxSpYHZi5wuHJUmQyJy+Pt7
         W0RMgzsPNBbR5l3eBS/78RnioY65YD0F6pvEFaiz79TgfplKnRvL/PEiHvgK8pfGU/DP
         BOYq8U7zk8qqKuc/lW/G+ZKkIYG7NTY34iaYvGACxJagx6168mK+EYwi9QHCnbKeArsJ
         44PA==
X-Gm-Message-State: AB4q+uGnZKODRc7jjaY3biwkaZA/JfJeQntZ6vq0hjAZYnVCFeWw+m9X
	nUcrDquUBlsqWwNiTviWHQyBFSepgsiuPsRLK9mEJuW3Hw/ZqgZHcMvs
X-Gm-Gg: AZFdTZdilzmRZ5Oqi498W3c/4xFvZZf9G32DsIef3WR5ZbzUwj7VKepDwJLZO1XVQcr
	kV4x4nBHbN6PTUNhfLueRQuGqi0ZSzStUxCaL41NnjIw0S5Mbdo/P1YmdMtFz3Oo3e9CEFN3Cg7
	kq73iQTMpcfu0XPETVkPE4+CY/GiAn75BWZYtO1DxXyjj2GkHFeaXiputWpg+pXAnFmq6TN1kqo
	8Q+z9mYJiuPxqlBGa+3WoBJkvzLio1mERbiA0OubhuGpFwiad3ycbIFudj/fonGdBlBd3f52Itw
	7npkn+/LaLlpnRyVWqyTgycdLA5A61Xg+MgVDa4Qxvh7Ig6ElVUXzt85WIS7oy74ow8Gtpu904k
	H1pNAThplkLn5ho+j9BjpO7yLhEo3KrxB5csJ19yf5c+v39TjdHdtZaLpqAQLGK2TbZbXN9aqTM
	MfL1D3XfQXrHySeV/NUW/BCHvuzWbSVBfKdBfqO7SLdIcsKyQyN5wxvP7+llH4VsTc14qR6w4qX
	lixj4Vjr2dEw7zbiuk2BsqSEQNvXpsK3YBJMc4PkFUmR9V3M7CEbym9SvJBSOz8142nl9H9G0La
	WcAz+Ms08PJulTxWWIAPAuRManymMjdn6sp+xvYnL06oEmQYWny6gUuAEPY2r09K9QYPJh25vqK
	nmDVN8ECSoSNWWtqwH2MJXze2nY+mNe0eUaAgs98KEUC7ndnnAXCTJ5qfRQ==
X-Received: by 2002:a05:620a:c42:b0:949:74d8:470e with SMTP id af79cd13be357-94f0ea77cfamr492414285a.5.1797531988369;
        Thu, 17 Dec 2026 10:26:28 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:73::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f7a35b1sm466151085a.43.2026.12.17.10.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:26:27 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 35/36] selftests/bpf: Test typed arena objects
Date: Thu, 17 Dec 2026 19:26:26 +0100
Message-ID: <20261217182626.306128-7-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275806@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <327eeffb9fc0fa1599387562ed8bd1f25b4ec185.1797527076.git.memxor@gmail.com> <sashiko-outbox-275806@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu Dec 17, 2026 at 6:44 PM CET, sashiko-bot wrote:
> [...]
> Does calling bpf_kfunc_call_test_acquire() here break typed_arena_setup()
> when bpf_testmod.ko is not loaded?

Yes. In v2 typed_arena_setup() skips when bpf_testmod is not loaded.
verifier_typed_arena skips then too, since it shares the probe.

> [...]
