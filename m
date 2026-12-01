Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098000;
	b=NwZ+2FHcPyNdfErTadOqa+502VzTfr1tbSR//6EKyQ4LVkP+TEVSpTRzj2TDFFb5qCav
	 RCe/dgvOLkLSwLGZ0k/REq79X2oTyU0XrGUDbf6WJhPRNazxZvx5g4ahS1zIK7YxXeqoi
	 jovDfByDNnkcYePxdfb8YZQBN3PLdTDtX9nd0X479odnbeJlN6r00PRddsRYFdkrPMl4d
	 zqj1Gd0MlM29pPGf3pYEKRlezpht2DwBUs1VNTHTtZY+qmGgyaYOpMI2vhrBEbrjj1uWY
	 eQqrFVqhhQM/acdiQm6WQOyS7BsYHhnKayTbKTolOdl3i5xiNwOE40JjQu2PCZXks1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=SFJDS+3BFfrkJl1GWSkPzmcyIz9+NMA60UzVOsJOxeA=;
	b=QiFINDAGwvZ5aJAk73EZleF1p0pRIzRnVD4r2OzKcZg/QsIXGv/iMbGo8gmzjcUaSS70
	 uTxTZoEz7814Orc/t1cZ9OIEUnYVZXJATO3P7yOjz3u88gZTZCzYhB4lrsDUekuCEm9oW
	 V4WlkE06r+YHRZNy3eCLlqozXSUaSOnaIFgtsOqgBahV5RQwcucVP1vnF+98eclWrUNnM
	 JuOWjIhOgBxTqRo/yAe/CXLg8ZYvHd5XcP8noC8uJVl7806DaqjpojCOn4PndVLAsC0Ee
	 mIZTCwTBqnGwbbv2vlwIcBI6Upd2mYMddTufyhsGB3yRvLJx+BNl3zpZUCu3VMMH0yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrfafG8+;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CAF606A682
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53CAF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrfafG8+
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso7475594a12.2
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097999; x=1796702799; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SFJDS+3BFfrkJl1GWSkPzmcyIz9+NMA60UzVOsJOxeA=;
        b=hrfafG8+a7U2zpbtSMlAudR4tLig+c1gnXI8Kx5j2kjjFfXDNttedHlTG5e0Y4SdHo
         XV2TmbwgcgHlgAorwpsPddTxqqADSeJG5IG3a0WkObx5laJp7wlOZzz9iaIo1JCQYOHB
         PVO1Gg2qMdZN59LJqbeOP20Z0limz8C9J9jr2htBFUYPFNpJawAUQMBsnYK5p12gQCbM
         ff/IGwWSBXQeXGtbtjneBtCFBoN7A/Uy5scUKmi26eQowrSMPJq/QmjczeE4jyGEpUbu
         WsICSQ/pKIRXEPNEOyft4fx4qn75g/IrQSOHVC1pMCP7H3j9Vh4g7JFYfqKe6WhiIjpU
         j60Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097999; x=1796702799;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SFJDS+3BFfrkJl1GWSkPzmcyIz9+NMA60UzVOsJOxeA=;
        b=DXctL/KKmrrXlk5uZV9hJo8H2X1pOed9ijBl5WKH7wuSfQ7YHZvrqqjqTT0bfx3jwR
         uMF/g8vVmclA3KLWIdcXj3EmzhWZ821eSdrWD0al+UOR/9jzZQWMPhOLiBQH2Q7VnRx4
         Gg0d/acnMMkJLGUrpqZHmTDrwNxZO6zm+9n8nf+v24Pf2Kr6FA45Y25cn9X38D963Gti
         Jy2yXD6FVKa9Kc6LAVe5wq0iBEKhgASNp2sP++u3iqpDFFOF5980wXKdZk1DsDCIrYhT
         cpEmg21JN61Eh5VjSDG3fEI/dXAX7BTofaMqgtIzqZuYba9M1V2e3x5GppNJuhwwMqAD
         UBJQ==
X-Forwarded-Encrypted: i=1; AL+hErEJroBY/xyk8eKr2pnbK4ypxCvX63DEKJTGQvLzFTOz5cjVfXEGwq4ZUw4WiDFujbLUfAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zFS7wRLzIb3EnUiUgvK5cHNHnBByFBH4MXteSyjwWofhj17re
	oYU1SiYLKIJzRIGjom8Wh3boDPJg5L5934hCj1/LTackpy22ZM2yKT6e
X-Gm-Gg: AZFdTZdP+e60LRwBESrp+YrKSglOqLeK2Lha6DVmJPnpQw16HI1FQ7YkJ16vW2aHsmg
	AU+cIfOPkAwu0T4sG7g7R5aRK8Ei0Oa1GppzWPBzf42vzN1wrO90hwtgS/HXmBO4fojFK9S4+j/
	JfARuHvHwopeFIlczWpgj+nZ7d27ALNfquv5afl50jVkJthcpAbgiq7LjCNnojyYIG6Y4TYezYe
	NA/TwmH0HV+rCyeZZyIU4uPq2FgwEvbOmumtLvgvbu1mLpkC0HkcaF+PqEmXV6KARJZnJ3+aOfU
	RdXiZHjtGPP/fXVKspM3HBdw5NVP6bJwz7a17poJTjOHcMW7i2Oa7TtjrJJv0+/HtlSGCdN8Dij
	ugnVOhwBQs+elI2BQ2VeYeNqSCDJIHaRViRKtcyx63JiiGFexyMMY77BJbD6QFDOzAzFli/qjEG
	967CXg0KzrW2DRmcz3LVf3JdYVLFtued97uAhPiL2uSQ9xu9q3dO1AG1V3dhtNkmNLPiQhLDF9g
	RPUwBSUtXQ8g8XNxSeOGskxHycQcD3BtN/I75YiP3T/SB9F6Nj4Xd8v2M/Y+bmywWkY/K7YKT6q
	e8jcuPlEX2+a16F3GjjQ4vooVpM0lMdukE93jKi63r8syM5A2AQZfwTBtnQRabD8dMJqRBoctuJ
	uDzvl7KjUg3UELqL/sTOMPZqYQqO8REVvTQ==
X-Received: by 2002:a17:90b:248e:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b5029e13e8mr15164126a91.8.1796097999454;
        Mon, 30 Nov 2026 20:06:39 -0800 (PST)
Received: from localhost ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm39707241a91.10.2026.11.30.20.06.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 20:06:39 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 04:06:38 +0000
Message-Id: <DN93LPR1X2QA.39YLUWPCTW4F1@gmail.com>
Cc: <emil@etsalapatis.com>, <bpf@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "George
 Guo" <guodongtai@kylinos.cn>
Subject: Re: [PATCH bpf-next v2] selftests/bpf: Use unsigned loop counter in
 test_buddy_alloc_free
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "George Guo" <dongtai.guo@linux.dev>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <eddyz87@gmail.com>, <memxor@gmail.com>
In-Reply-To: <20261201034459.20785-1-dongtai.guo@linux.dev>
References: <20261201034459.20785-1-dongtai.guo@linux.dev>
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

On Mon, Nov 30, 2026 at 07:44 PM George Guo <dongtai.guo@linux.dev> wrote:
> test_buddy_alloc_free() picks an allocation size with
> alloc_free_sizes[(i * 5) % 8], where i is a signed int. That is a
> signed remainder, and building the BPF selftests with clang 19 fails:
>
>   test_buddy.bpf.c:109:54: error: unsupported signed division, please convert to unsigned div/mod.

In June you reported that clang 19 cannot build libarena at all:
https://lore.kernel.org/bpf/20260630025809.74043-1-dongtai.guo@linux.dev/

  fatal error: error in backend: Cannot select: AtomicCmpSwap<(s32)> ...
  In function: arena_spin_lock_slowpath

arena_spin_lock_slowpath() still has the 32-bit cmpxchg.
libarena/Makefile still passes no -mcpu.
By that report the build with clang 19 fails with and without this patch.

The answer is the same as in June. Pls upgrade clang.

pw-bot: cr
