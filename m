Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005788;
	b=iz+7hNvQCKg7iYaJuqdBwGGbWIlOt0f9UqyM8Tu43oBwcZS7DhIAcRoEQTq3NNG8qW51
	 u92TkmiJJbmJCJREix3bUE0OeFuap2yb/wSoq0XnRavZWdo6pb/mMHM7I/W3P8rh6NqAR
	 /jOHCn54Q9kbsEvpTKP/n75wsjiqjtD1lcZnySz6aiTWboYEtOGBGMp8pN3XI/vDbX0xr
	 AUNtlh8DpS3XW+9Uh6eMY1aWxXPJCDtliRkIKh2s5uIlKZvEwO3v2Inz/bqiNaZMvi9Io
	 Gae9+1SeEpDWEo7uxe/fVFySDt0vEtMZTiMFQStwg5OUy9VhA+lKEuAfgsECf098pNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=3E97JptQn0d0Y3U2MDSKAUduKbcZHqm3yYZqjIgssTw=;
	b=vBoR8/GiFTmu3hb/JuE+S3Zuc4WxZgx2ukcGT0YY840WBhQ4nvILoYhGfF6G3EHl3tWz
	 O8nSX7mq1mecmy05pwsHx6ODCOKmafvfVoHtSRExRRb6jY/d6eQWMccEbkuQqE9RgdFMT
	 UBFMcRxyI43A33GSLufPD3HoJEzexOx+D1tG9IENC9pvMJmfG4sw1vzlUG2moY2MTafD3
	 KtLbr1cKvfecp/8U08I8WqlVFNhyAgw1UQ3kh6zcJq/ePQUSS6j9+h1Uj9jdYKYcamtqk
	 8z7t21XzFpJ1Vw9hiTm91VpymT5bCa03gyca3mFGTDD35VQsVIL6opHTJf8na2Y5iSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AXOWNSMG;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD09606A334
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 06:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD09606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AXOWNSMG
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f1c50656d8so516085e0c.2
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 22:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005787; x=1798610587; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3E97JptQn0d0Y3U2MDSKAUduKbcZHqm3yYZqjIgssTw=;
        b=AXOWNSMGp6UaxNtcnyiXJoG+ziubkgDXCrtjmXGf93exUGuYX57+67kzXG4kpahmRW
         S/+MdBjFUr8ZGmP3ROc6tWnG2BZs3w+SzCxUni4DAp/k67ky2+qz2eDTHL9ADRgBd0fB
         E2n2Ff+HeQ4M5q1Rb4waSYFQCrnxcC/D7LngdYWBeLsozE5vkEWck4CoRNtc3mta4DOt
         m0nkI9dR2XKio4v2+lhrKFqXmsDgARE8oCt15bsnyYFJFP0zsx30i5vUPurP23ODwCxM
         Wp5eYQjRm58+iQ+ZS4G9upL+78cuLUMsO+5Fr02FW16srafDxTO2fmDQylddqmQEU8mj
         kpEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005787; x=1798610587;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3E97JptQn0d0Y3U2MDSKAUduKbcZHqm3yYZqjIgssTw=;
        b=lisWOAJvbed0bxd7txR8mCMWMeXLu5YjdmHQ9aJeRap+ij4ZPcI39QwyM0K0Xtw3V6
         CXMQsb/mOxHsc6d9YqtSDoj0j7RJmZUsN9rOy/UaZabdSsXsODKLKg4HijbJcfxkRle/
         7mbhaCwLwQWV/cdszbBYJkLo0MPXM6jFnVWC0Mzedjp27H56f/fwOojTMBFkOhhVYTlb
         n/Ucw9gySf24nfnKHLPcmFmoAW4S0LE8jNHyxhtr1D6i9bW3MBu3xL9V10rnw9oWZqsV
         ur6fiHONthWUaAGuDJ6f/zWzCDKgYjrHPbmn/Dqm9FTFP4ENH4jFmcJaDlNv1s/L0tgF
         kiaQ==
X-Forwarded-Encrypted: i=1; AL+hErFfcXXmN86l+ngJ6EpZYOIwyl/+OWIZl6AeaKrzPdaD28E4DpTuLR2mXcrUmo9crky4QK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc341LlsXhOtlqWrRdpXvvmQoXuV3TsLJfZyxuZ/SXPpssF/qu
	S18SYM+IdhQru6X8fqaPJAAztUcRbLeOBaqmBfjVSUIIUpOOusG4MdFYKrNpjg==
X-Gm-Gg: AZFdTZeQwV2bwkFD2VG9FSeJolrH/9B93pAbty7hmOcdOvP+BJEfO4a5yAwDfPbhKr9
	z4StUslkksJhFoKZJy56wxdXaGhOoDYAOLmJMKKmoiQqd/1Qd8WAd+ujehO13pKmSYxSx3wenwd
	SXFS3rsL/nFRfL8M1SMtCYsPpl/0JGUaThdZiW135efFDmk94EqEAKagFg388ODDdvgeo6Xfm71
	f9OWEjSofqsJwUD6Nmwola9/ZWZyPq8BROf+7fSV6vQW9mb+SC4SiT/TbcnPuIAonTDEGSQZKtK
	aclrqkkfEuDrIySTTwcmZ/ZnRpKmq0Bto6jjJBL+xaPH6Dckcimy5LUj0bUc1DPRLY4pH1tF3Ks
	B9/mUgaYAIWGnjI7+WsniQKfdqSw0u2hd0x7bVG62gw6Z7Quc4srsWlOt/2gzlNeDlEAqjlWhmg
	eLQSlH9KHMcMAcmz+cO9zxWuZyMAEuhMq8FpIey3KZj0NgmWYEI3L9dn0/Iefpjw/Tg/jhFmdLA
	yIVFSgX+olPTSUW7lLMg/XmLKfEEqg8GGT311mkPa8o+mrsh/csyeeAj3x29tRN62Jz02Ukm90l
	pr9IrTBW1clHg3WPvNadQdHXs/fav5DTNmAgS6g0noKai3wT4Pu4EhoOP/EmUfQ5lep0QvucnTF
	JyS3mz+0WYMhpRtUVRLUDF9ix1uSARH7JcTIdYGHczZaJqHWEEd/O/Tymic6iYoJ2ogLznuMadl
	+g/KQxlhqpPwUSpZy9IZw=
X-Received: by 2002:a05:6122:8b06:b0:5ea:dbae:3cb1 with SMTP id 71dfb90a1353d-5f1f4bfdeb5mr1382766e0c.19.1798005786516;
        Tue, 22 Dec 2026 22:03:06 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d902913esm3675946e0c.10.2026.12.22.22.03.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:03:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 22:03:03 -0800
Message-Id: <DNRVUU3LBF4H.1MQQWXQUOUR71@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "James E.J. Bottomley"
 <James.Bottomley@hansenpartnership.com>, "Helge Deller" <deller@gmx.de>,
 "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-parisc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH RESEND bpf-next 0/2] bpf, parisc: Add support for
 BPF_MOVSX in the JITs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nicholas Dudar" <main.kalliope@gmail.com>
In-Reply-To: <CAJZwKkhAnb-bThtTRV1HjEmS+rmVi3X4tOmtgBCmynJfY_BNMw@mail.gmail.com>
References: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com> <DNROY9S7E74R.3OTQO0H6W9ZWK@gmail.com> <CAJZwKkhAnb-bThtTRV1HjEmS+rmVi3X4tOmtgBCmynJfY_BNMw@mail.gmail.com>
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

On Tue, Dec 22, 2026 at 07:40 PM Nicholas Dudar <main.kalliope@gmail.com> wrote:
> Done on bpf-next 204d9a62039b. Both patches apply there unchanged.

> movsx is the only subtest whose result changes, on both kernels.

Thanks for retesting.
I'll wait for Helge's ack.
