Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164074;
	b=0crp8hLmpnTAVGvYo6XconevX1BHfaiSEyW4eG3COQhsImTQhakKZd2dlqb9xdm/vc3U
	 U2VtFKKU5KGxN/uF4unPNiXxVcNwFGZ1hoRGS5qCV7K4V4S3vmd/tA5fZ+07dgS1Nh16x
	 y4XsEi/TwwbJR+SXaMx3Od7FblrfnK3mSh08VCzbjXystoUmZEqCEkNQcDZr+KiFsMP5Q
	 FKBN13lI/fS0dApPM12G4kfSll0pCO+bQMLS7LycZB/uca9fi8eDBvNrjEKOgSc3+6xY1
	 dhzUEG5t+XbFyo0XYJGxMfwdcnrU//m5Sg90rwdgwzB5PqiOwOQKkBjPOo8n+8MsYdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
	b=IQ14ydxAtf3R5VIowlSnQl2d0u+Tq8GQDI/S48105u0cOYAU8BLGWHrLuSY7fZjBg1Vr
	 N1Ox/OVfEFb9BU+gb1uqrbmC6moGbiBN8YFC1c2p/uz+jidfnzfesEgNlvR8LV1kfhdJJ
	 jqmXYXzR7TpmlwUnvgIUU3qFD0qsFl0LgYicj/ZUl12idzioeY09dgg3GLO9Nng4Wvudu
	 8aYDxAKn7aSxCq0RTUaZtOl5j1GJtDLa2bnWBLdn4mcMmyJHa0TX+5Km1YLayf9voo37A
	 iPZD3EbRDxqzkLdJvtlNsKlX1HjLo7tK+4AKPZW4VgbryYU0TiakGPA/UwGiT1LcUtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7ateiUw;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB325606A32E
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 22:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB325606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7ateiUw
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491971ac844so10720936f8f.2
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 14:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164072; x=1796768872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=W7ateiUw/FUsAdT4l8ZZDCo6yXOsUnbWw9sScsflcQXdy1sXI0letnYUT7YeUybec1
         Qis0kb6FLlE/+GAWEycv0ioDDrXdFY0UpG3LElk6bwC7910ksLvreHaubkJ/4WGte4Td
         Odj197C/Hpt3p0bbl1hkHwmizw53c9YAhaWlBfexxrbc+mCN0TimiVQC6XYxNW6c3T3m
         KFpRUSOmZPrGnMDl2hieKFxPRMsYIoDxSB3xRqAF+afmdAoyDx6aw1XYCWsra//o+154
         Oy0x559mw4xf/2Ywll3B6MnRmdW274rFzZN4jTfEZOiQyQngkcRbTRB3yD7NGRgjcaUq
         8Wgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164072; x=1796768872;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=oKBtbPqoktP41NDt7Pbmaymr9J+mVD0Y19X5CH43oPxlSjvdPmy5q3A9Wxzi312TLR
         psA5toIqbGVQEmgbcK3Q6CPfhbtshA/EkrOI/deHAeIFu8TXE0703wlGFTHjgs5kL3Rs
         O3wNmvhGvhWStPOVByEx7l7cmBsd2BEtO4d9e0sYavQY7o+FO07GVRLekKR0JBQ1Hxnd
         tZcKJiYHbDMhfAEoA4Zcmtf8CFqMGH4Sq8akWf2cI6h5v79+6w35VvM7CQvaYYwW8054
         5Gd3mqC124wDaxa8GxZ/HsNEGMMW16s25V8DezZzOFqJAScE+Po/IQ9LQfFRnhrWRtxl
         TNRw==
X-Forwarded-Encrypted: i=1; AL+hErG962jkIwIbWfsPB8MLb1mWJi8bSkYa3y2meUkLgP2oLJUioVL/Rcy6O4KDj3PmdmMmQLc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CLD+ytsHxD0dgC42DRc/SBKDAYkiHCkb8768poSGuSsSifSV5
	6pXXsrj3S+HyqwcnxrgiwM2n7P3bbw8BMvD31EQsfaqA3T6kevMhSOrt
X-Gm-Gg: AZFdTZfAKPhjgjzbkjjLNqMQnGvPznoV5S5sYdV85QGSH+vvoetVKhrMVPF85q+sqGF
	w2sOHoLRzy/qV8nW3tLnl6E74tX8GLVcEcN21ZURGyS8iyou3j3mnKgJW7N+nnD7LxEW7wpvYY1
	rj3AIY6Vtaz4nd7a6Amp/GCfqRolyU8mUzl4La84lUU7z5woKAjjiqLBNPKRnS8JLAp8SDeotml
	q5wyUDpkiJsBYiUUneD67ZbKOU/P6kb+Z2586C5TSCW/3qEkt75ZkoCynlCHcw1orFpwG9GydgB
	0BmYGtn7IohoUqcffzQUx+oUWUqsx7Rb0sFxQfIiT58x5cwVvu1+U35h1VYFwODu9ZZ+BdzDrGG
	cOUXeMBGloUbjY06VjAsx/2DaXoCxy1dT4mAWcGQqKGKGsPC7canr5y9BCP3NodxB+gvCTs1+Dt
	fyK+2oz1F1iwU8BTzp1DKeQ4Ztj82DzvffSUxyFWBzR72LjO7w7Cb8lXwHZF9wztmbzGUOxDzkb
	evZkBnxNFKy7wmrYdor3hqeT8NTDnu6d0RZAIpQRPb/fnuLEQ5a9BvATBYIOmRGXxQoUjunLKdW
	nQ4fCYlJn7bUJGXBG3TaK8RqABid+wMgiNnL6aoyzUgFVgXu5ovQQlKEi6n5j00G
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr80962224f8f.6.1796164072148;
        Tue, 01 Dec 2026 14:27:52 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm80687526f8f.59.2026.12.01.14.27.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:27:51 -0800 (PST)
Date: Tue, 1 Dec 2026 22:27:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, rostedt@goodmis.org, mhiramat@kernel.org,
 mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org,
 frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com,
 will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201222750.5f97992a@pumpkin>
In-Reply-To: <c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
	<20261201111333.2bc36726@pumpkin>
	<c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 23:03:55 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 01/12/2026 =C3=A0 12:13, David Laight a =C3=A9crit=C2=A0:
> > On Mon, 30 Nov 2026 20:21:39 -0800
> > Song Liu <song@kernel.org> wrote:
> >  =20
> >> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> >> functions"), every function marked inline is also notrace. When the
> >> compiler does not inline such a function, the out-of-line copy cannot
> >> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> >> be livepatched. =20
> >=20
> > That seems entirely reasonable to me.
> > Anything marked inline is really expected to be inlined (even if the
> > compiler decides otherwise). =20
>=20
> Obviously not, see commit 60a3cdd06394 ("x86: add optimized inlining")

That is just because some things are marked inline that really shouldn't be.
And they are still marked inline, and the code author probably expected them
to be inlined, that patch just lets the compiler not inline them.
It has also forced a lot of other code be marked always_inline=20
I remember the sheer amount of object code that some large (too large)
nested #defines generated on the SYSV kernel - inlined bloat isn't new.

David

>=20
> Christophe

