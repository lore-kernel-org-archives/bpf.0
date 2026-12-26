Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326436;
	b=1M0VOVTb653RG3Mu0rF2/SPOqc0c3VOcPoJKbSdlnTBgsUs5POuuiSHw+hs85RtJTdrq
	 LI+c22kaO5bx6tpsrZKPhWVVL7H6V1FcCETJROsux7hyl9zyapjKuQX4zFGZdrWuciZO4
	 GRJrOjDW1OxzI162FqYzBf7hFbwhc8VnvuYkFceoN1/LedYG0UuW6qMuavpFuvYx+lO/z
	 QeyK1CDGM6Cqj0bPSCJ4zpKKFpMJ04n3qPLD0hfU0w9dkOXR5tPwCnU46WAjbIpWG7IJW
	 F/RfnGIVsRR5eaIzLZjVSR1IM0dgQ9kqMeuVUX51Fni0DEVvuypnxtIQG7o4W0X27yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YYZK80bTnsCI5O5YaB+W0VO3foABbuEl15YX0vy+Z5g=;
	b=xAuyyG0HIjvchbXWNNMoVyAlIOKXInxJ+PJoZm7QcsdlMZiw/S6ukEf9tkAXBD26hc1o
	 PNZVNVwndSgdBn1h7ljRIJE7bOD2wgAY2z2/hWW6wAQfRsHvoWQnid2BUe3zXIBVM+GH6
	 2q3ceRKj8AQelAmvmELIOxA5MnLBc/TBrq9e2wPsnAMj42SYtRdF23QfP5KxSlq1Ny97c
	 ldAQh6i15jDUAL8a5I7OLlEwqvrHHf4daGdBAf5kdwXC81UXc8eaGFHGVQkIAJQOYMBdx
	 Npm6kK71LHWq9dlpPh4ReuyN3sytSYt5dr0MWMWymgAp0cjG43aTIcC8LmAF6Ys1pYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=vFKSPMbn;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5931C606A31F
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 23:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5931C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=vFKSPMbn
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so38953785e9.3
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 15:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798326435; x=1798931235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YYZK80bTnsCI5O5YaB+W0VO3foABbuEl15YX0vy+Z5g=;
        b=vFKSPMbnY8f/4HmDIlo6iyD+M6p3jm+yZ91h6JggG16HAOe+u9N/5TeXd7p+2OpA8C
         pBGjqonAa6yjbFiKJ17wRGrbNB9nwuvKdWUgxra/sBbZb7jrrkglCmL7PcSgIMCtQXCp
         9Z67iv4kxxAnepjdJr9pNo53s4crR8LHhZCs2yU2YNnTD12tizsX6tWsdDas9HmdzLuB
         qOg8769T6HgYG0P6vy7YaqADicQgvtlupOYmlyjH0dT7byHorFWJSAF0x6onyvJGyOXK
         q7qb9CT3qBkJ0whqJ7A/05RNTD/B2BQz0acVsOi4Tu7DhHtt4tsHYFmcJa+ITVYh2pMN
         wA4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326435; x=1798931235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YYZK80bTnsCI5O5YaB+W0VO3foABbuEl15YX0vy+Z5g=;
        b=fOCEjRQpIG1f1GiIEtPFw1I87vapxnYcsSzkgBIAdIBFgdJz4JowzEOZINyC+0rW15
         BG1uxjfRYNu6slli/iSD5rnWxyMahuhzW50k3nbKvsPlED+sMKlrid+clH2//Ha3QnUd
         etwgkNlMqJftL6OFIfF5JgyUKRFDUMxC/doBq747iKqbyNiXlrRB8pKPORr1pkPkbOGV
         FWtOyACK/K8LEM46sGmyAtuATyOBKYBEZYBRPEMzhsMoo8Raf8VpXJ/LjBDfeXU3Cm4R
         eUNLT43FMqzzs6toT18zssR5zNIYzPTFX+awZoq58KlHOOO9Fl9KnK7fukcMFFUeV/e7
         WWxg==
X-Gm-Message-State: AB4q+uH7ixtCLcmluf2Led6Z+KqhhVxnjAZVZ7yWidDGVUl0cnYQXAJF
	OvcEWi8KH7ROhWICkLcPIoiL1ZXkyubtP3O5OjW1NxL7qmSrWwSe5XErIJEaDrts7/X4olquBvs
	zax9lC/USse4=
X-Gm-Gg: AZFdTZffGBD74pwYZ1kRWT0O312iqhcm7AxiR9DmwnMGggdIRElPnNJDbI0wVLHntbw
	Ke9zfE8w+imdJ+0SfFnPsHDbMako7fl1dGBjDqChnTzU09yWyceniXXTC9mhdMoqJoVjVENmQ9X
	a9xzKQDI1E4ltr+GDyl3JFDg9VHEKhww9gh1X6Hol3y3sKzgxKWbCLKYSOOMDo238mZzZh8ymEy
	lCXTDp8MlMLhH8vuOQDV3IXCMVX7udjYWbkAxjp82XhBpWOw1Z6jLuHwrnd9j3b3ZESvLeyim2a
	qDGxCJiquOKzdeOrF3wPXS26C4r3/c1Tc1cbOjXJQEcCZhElzkApqNyymBG4KFCKHeCCLHXAcye
	UNOOXQqMwkgCr7TAWQzhaltd9x8As1Jz9bucZ7+Z2bfWOrD2lTOYOtrQfEE8w1O53tAKcQkNlwj
	fwjFnn5s7dbEjrGLWurImySDqKBNDMvq3kjPnU5j8oMtiEP5jwXegV1UfJ32Xb7uIE876Nkby5x
	8VvuT0gb0GwD4cB/sWUpaBXEB5zTc7zIFyz+m3yAAIGtrE08fTFQfGtMJiK0q9WEcsbmE7iIMzh
	MrYLbhfadqfcBUkMQaKHwkIxcfnEp3VwUmPwp2IpskFIZIlHrAE95N1N3o6OaQtrxGZsHw/GV8S
	Ych++ho7FgSsVcvS6oXeS8iv/sPyaYXPDSqNDQYzF/Rd3mLU7cQZ65/G4BvaIO8L14rvvsctool
	VvQYPKPhZQArkD+8L4vRfZcMCV4fUsRdnmB1LQJ8D9qp2tPzUfg1L8VZlsRUSegXiPSxDg+iIx9
	YnSXkb4cQ51JmTYHjKKSMlJegU9eP2fUU1+dhlrSViJ8lX+
X-Received: by 2002:a05:600d:82c5:b0:4bd:b7be:f2d7 with SMTP id 5b1f17b1804b1-4bdcf8dc9a2mr241487715e9.32.1798326434322;
        Sat, 26 Dec 2026 15:07:14 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm474431305e9.2.2026.12.26.15.07.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 15:07:13 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 08/15] bpf: Keep the difference of two pointers into one object
Date: Sun, 27 Dec 2026 00:07:12 +0100
Message-ID: <20261226230712.41896-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288981@kernel.org>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com> <20261226132126.95296-9-sebastian@sebastiandrazsky.com> <sashiko-outbox-288981@kernel.org>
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

On Sat, 26 Dec 2026, sashiko-bot@kernel.org wrote:
> Can pkt_bytes_left(src) underflow s64 here when src->range is negative?

Yes. The result is not used then, and the kernel is built with
-fno-strict-overflow, so nothing goes wrong. v3 will subtract after the
check. v2 returns early, as I wrote in my answer to the review of v1, but
only after the subtraction.

> Should old->range < 0 be old->range <= 0 so unchecked packet pointers do
> not count toward top->pkt_falls?

They must not count for the others, that is right. I made a loop that
bpf-next loads with 2641 insns, and v2 refuses it after 2672014 because of a
second pointer that is not checked in the loop.

"<= 0" is not enough. After a join such a pointer can have a range above 0
and still no byte left behind its largest offset, and a similar loop is
refused then too. Without any count for them, the selftest range_falls needs
1618992 insns instead of 781. So v3 will have a second count, for the
pointers that have no checked byte to lose, also not in front of them. Both
loops need 2635 insns with it. Two loops of this kind become selftests.
