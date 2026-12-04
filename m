Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366978;
	b=y+EXrjoPt/gZzAVR9+Z5m9z+JkiAuelX6VbYkwGSVvPKXg4yu8QG6u74dc85EXWo51vx
	 ofYu032ZeGHNqaruNM+/uIS9paQinnbz7VO6UnW31dVvk0Z5frm91SGEGjgXeWSRAVS4G
	 zIUof83t840Ahc3izHNN3GLY9Nc2aJBxQp2Ecj2KOVdNhFtBZAYbUmgjoyhRDwqqlN4Ce
	 K7mXK61OPG8Ck/gtk2d4FthBGezwJlQeSdRm/bIDnFG1qUkW149h8FBnsV2fSIWEbNHm/
	 RtIxy1kzsTt7zhHy9rCRD7AWmhdp0Z4+VF8bT6UEy7GR0XEPowvZ2C/j7iDjmSKB21Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366978;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mWgOF1RmDuD9QWCicwYjd2zI0ye5UP/uyWRGMmTNmJE=;
	b=APswKaohmCY2F0BbQkFVrk/ckQ3JBb7qdC6TzAEyrIbKK1cCiaQHgY4xMiZn3QQH+wVk
	 rasMwCdnG5L0yK3IFHus37Ytb8kRDBiLZS38UvwmdqquOb3W5q35i0iFrwXa8nFVmLgqM
	 sjsJFvZo37Qwg4nBuHBHi3i8swaSz/4+2XwffJkHZhG6em9C8srloGEw2mGNXEl2RNC1b
	 Wvq0FGS5HzbQ8lOHJP/jBz2RHyY7t5F2eDFRewCBd/rEsoGlLIri4LkeLGPRC/mrs5Zgn
	 rXhdhGp/6DOIyGa0sRMozDT1J9M2dOyz3vUjz4i/D+dKXuSS2kJpjajMElXEz7Deqsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=G7aThqcx;
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4342606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 06:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4342606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=G7aThqcx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796366975; x=1796626175;
	bh=mWgOF1RmDuD9QWCicwYjd2zI0ye5UP/uyWRGMmTNmJE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=G7aThqcxZevBPkKgaBB/hhMqHejpdp6U6knWaooI+E5Whf06L7cBIYy/EZZJ83Cq8
	 nsawHosXUum1UQTGkXcrOWpeQyW4YtwKKTUqYwp+9TpKENhd8jXhl6det56y/P6zXt
	 O0gHWo3WfckrYAaQecb+HNOd+42Te7xjxUGa++D6ITbjA0AG517wUw4R8Ni38pm/NM
	 Jglwz7NGjOHuLcPyddXkAswewP6mKXGkc0oBScA1jOErFWbyfoOVAG7hiLKi8vjESK
	 aAYxnEwa/lUo/fPPxELWI5RKc0AKdv5C5r2fffiHmniMC9UKocotPAQOkf+vWxzhom
	 Gls2GSeewPD1g==
Date: Fri, 04 Dec 2026 06:49:32 +0000
To: netdev-bot+sinfo@kernel.org
From: Paul Moses <p@1g4.org>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, martin.lau@kernel.org, kuifeng@meta.com, Alexei Starovoitov <ast@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH net v2] tcp: Skip congestion control updates for the same instance
Message-ID: <bLP1Wf39iCbr7qojSmxLVPMZ3f_gVM18NMbCCC4o1pEpcAxhGptWg3hOaDZE0TuItDdsysv1cjFPS1vMQnht5rDfADViIf6AAabgwykKavM=@1g4.org>
In-Reply-To: <179636681177.3305.6291918735910856287@kernel.org>
References: <20261204064347.1236840-1-p@1g4.org> <179636681177.3305.6291918735910856287@kernel.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: 2bf161da7abb53b86a7e260bc1384ce88026c7dc
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Friday, December 4th, 2026 at 12:46 AM, netdev-bot+sinfo@kernel.org <net=
dev-bot+sinfo@kernel.org> wrote:

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
>=20

Found while auditing/modifying tcp cong.
