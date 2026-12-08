Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796696619;
	b=j77xmHvF4YqS73hs6rn41hFHO7oAo/Z45FvUeEeEkI4elTCzhvsfnsxV5YOBPHfZyA7N
	 x3EUVtig5yo64I/RbvbKMITRV3aQOmd8jTeYkerV3yiOtQlag0A/t+KMo8J7MWFrHk9nS
	 IyONm3UMCiOnKeZgmnhyPVPVXAotXrT9Ob+V5iBCg1FHC3lRDCmfzvRap8Do9Uu5RqqIW
	 /55r3fqspG/W0YsIdsiqO+OBJmnz6FDpLglWZRR1E6vUhPh6rvHHC+ocZyG2NdNu9604f
	 orq+kCAvulgBbPiqhg8eUrC7mLDAsIO731G3EebOnMGu/ngTy4Rd/eslrbeGqeyfM/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:Received:In-Reply-To:References:From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=rq8JP1qDES7j1BN0Xazv+ggQsaylktX1FR9oNujX4DY=;
	b=0ozRZ4aaVCvjuQhPnQrWD79qU8GCuxlVbZRDc/v77spPq5gCnYFAI0Glzd8qiOn4sWNj
	 Ji50aO/Iss+gjrh2exYoWB2zqv41XWVbyk0HzFAoxnwOA41a2etKLjG+y8CryCrP/ziL4
	 X3ZDv8M5QEbuDmElO5V38sBlagDWssH8ZBDTsXv9MAhygWIIQSg/dWGl0ZwNZup6NFG2M
	 MTAb6LqH7ENAnWnhU/sisNfArvQhZuxsbdZM8xRfmi8tsQ0IhLg4DR0jw6fw9JaQw0v0a
	 VyPRFv/KwFi81BzIX+G46axiKeK4jri7CXtGhPlqIbzQmDWd31jW8vitaGOqkWCyTHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLPqjT+L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91897606A330
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 02:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91897606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLPqjT+L
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5361e313e63so44422501cf.3
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 18:23:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796696618; cv=none;
        d=google.com; s=arc-20260327;
        b=dct1QQfLRW6/MsaHwrsmW0vkHKR7+Az3JwillQf7IebW59LbE6tAC60Kpu0Iy+Nslk
         dWIXWyJ5el1P18Gw0LQ4DxwuPfE+JeCE9kDm8In6HtW+mG863G8Ylf6B27mjIrtg38Sh
         RHiioH9ANIuktFGWeY+dYQ1xEEh5MAciUBd6l23Pzem7e36CvWSQ55YWoFQwCDiuxBWB
         j6+r5iBus0L41Hei9joKksf+4AULCM+dtlnBYu29+bvXsZjzgLWgdCyspCh/8EufLBPN
         XGtDKO6j17z/Fo+rQT9gp7XTBe3AE3l3KnaZs12P6X75mYtwXPEpLAO1Kim/xXC6TctQ
         1aew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=rq8JP1qDES7j1BN0Xazv+ggQsaylktX1FR9oNujX4DY=;
        fh=2EoRG7THb6xOTWGKvNxXce8pWE/+ur770EvDrEjOZgU=;
        b=RipLhIBPwpsNXF65ktuUfi0yp5ijAflJ44oFjY/WbF12eRzJfdu5fB+KvEK5gsGuxl
         Awbj2xF4tU/Di/AsSq36CPohAhXwBlrxrMaxan6ig7O3X4AViQghRGsbf9oozZHTAZPX
         3ZbhMH7MvYsmYZk40NXsl2FduoI5B1/uvafWo0pihAboLWQHe6UnWQjuvcI49jiweCIg
         c2aYArwwJKnN4WZJSkHMk63KWz9jaGUHxAF11SRz61kT8El0IbZqALbLv2+qFoffz4ue
         XaCsAgh54KLy+7J1iBnPUBl7rdu4uxPVA9w82EbNe0JzWHCiAv9VgFibOXseKvWPdFuz
         cIeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696618; x=1797301418; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rq8JP1qDES7j1BN0Xazv+ggQsaylktX1FR9oNujX4DY=;
        b=LLPqjT+LhSnpkhq5LqUKlBCiWXOtIqvw+v1RZbpvGwQrwhGr9OJfEKw2/KqB9onEEI
         tJ53Wfyu0nWUutGFD/LF43SpmT75MrWH5beOwg3zsh7Wq8czudwgX44QbtHxRhdBRfk+
         tk9wD+8D6Fr2C/HhAun290QpUMDS5qtP1vCzbq2nZyWF0WIqG1gbbr/UlccBTT2JHJg8
         SCchjYXsaqUHKlCofnVpB7qoLjEoirNtfDosYQyaARNZoG80WS1V5yAV7ztxW9Gwk6lZ
         B5Xelh0usWJMkYBcVaaF06MJplKzcf1D/7eAThhz1Z4C9YGoiCYBwOh4UkLHle1ZazxM
         cxtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696618; x=1797301418;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rq8JP1qDES7j1BN0Xazv+ggQsaylktX1FR9oNujX4DY=;
        b=UM/XJz7a3Wedmjm9TFmksgahBDHawPFzMH6Ss3Um1lkZuYedEVK89IJM9u8LPA6Frw
         Fi9hk11DhTXkHFmzNxN3cDx+LkCzESkL+IQRIKDU3uxkPx8+AF8Ayul1Wo9DjEtat/VC
         JWjVMzonHHb++IRdWntNZg1WStJxPHzOI4OoappvwtI1Y0tHo+U+WFsWNwtEWcD5LozR
         05fSZ95LVCt5ioSutQ/QfQ1TOwmQmkbEcaZMo/YWqqMy/SMZeSiVtU/V2VKgyXVW4pVj
         vssuqLufyOZ29f3ibQGWVy2FoZVGs/9f3BVZTNxGff6HruZf3TyliLxdIsRg3DeiNSqe
         Om5g==
X-Forwarded-Encrypted: i=1; AL+hErHo0U2fUBl4hlua2SYv+LLJqZ5RAX1wHO9NmWrjyqctKgAkzrboI+myqvwf0TJfKIx4OP8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HFXNKqBRRMQmfw6PG+UqZ4UTgpUuOhYzoHS/je4cDzloE8aoq
	9UyZ+h4tiG1OiURJrBpbs2UXheiUy0dxU+o1WzZgh8F96L7pAc/NT+CIPRJiJEPZg9MTus0EY7R
	Ilca0Jcw6rAy0CdaDPLS2OBH5YkVY/+k=
X-Gm-Gg: AZFdTZcbngnv8CnXNsW0IGEUSM4x39fp3atMBIX28J4izevdJeZ6tQs6NvzKY4S9rCU
	IsdlZwW5dJdsb1Hff26iU+ogN/Fnr5p/jHGbp/w47bG9YpMLNe5+G5ni6YG90dhuWQuJzOdCDJ0
	NXVdugfytuP9kDc1YNgexjj2TFNK0dZoqbFpxdaTyk9F12NtNsvK3rT2smjVihSbO+yrMh0h9VK
	2giJkhFuY5zxkabTcuzxfFn60kq352yLOFSPxucivRt1j6YOaqzqpnYj+S9bsP3cCUZjWCHCeRf
	7DXdV5HTYOpFTA3Q+3jclcqlJ73Rsj0M02/q2DYfN+O/R2bvqfBzh6UiCsDNjx/b9q+vl9jGl2n
	YlooBDeOleUaQZwYMAGjnpB3ZLbpUrPNOHh7X3YWU540gfDGtJ5VShm/0En4=
X-Received: by 2002:ac8:6110:0:b0:535:20cf:96a5 with SMTP id
 d75a77b69052e-55e385a4137mr188586551cf.7.1796696618587; Mon, 07 Dec 2026
 18:23:38 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 18:23:38 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 18:22:45 -0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 7 Dec 2026 18:20:56 -0800
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 7 Dec 2026 18:20:37 -0800
In-Reply-To: <CANgfPd_m5XYR+sM4TMEioqHjGqKafH-84UMuf0yf-LovYf+KQw@mail.gmail.com>
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
 <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
 <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com> <179655145461.76477.1081548912221408111@gmail.com>
 <CANgfPd_m5XYR+sM4TMEioqHjGqKafH-84UMuf0yf-LovYf+KQw@mail.gmail.com>
From: Lian Wang <lianux.mm@gmail.com>
Date: Mon, 7 Dec 2026 18:23:38 -0800
X-Gm-Features: Aa3M54q-NmvMGaOgt5X75S1j86f16FbZs1wLLZkqlZ_RAxMD4pGjuoNvf3Ho9T4
Message-ID: <CAD1ZK4bAKtbzHf48-DAYHSMB6so8nXb1YuwxpEw58ONLy66S7A@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Ben Gardon <bgardon@google.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ben,

> Thank you for the interest. I will include a free memory watermark
> policy in the next version of the series.

Thanks for picking this up. I'd like to work with you on the design and
implementation of the watermark policy as the series evolves. One part
I can take on is how to keep a proactive OOM within the chosen batch
cgroup if the selected task exits or moves. If that fits what you have
in mind, I can sketch an approach on the list and work with you on the
follow-up patches.

I can also write a selftest for those cases and try the policy with our
mix of batch and latency-sensitive workloads.

Thanks,
Lian Wang
