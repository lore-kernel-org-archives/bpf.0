Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402063;
	b=1bI/BFMM/cdqdGfczDXOY5jBw8he30KFIpW9xF4Iwf1szhaOmq4yDJNtsZb4RFi0AS+o
	 w5AWDo6nYHj0fBtFHNMFMD8ziRN8kKLc3xzwZmBrdthCZdguv9rwKfOXOURixYr3+TsZN
	 EftqPoiPbZGspy1noGtel7wDVo3oi16nnSKt679KD4jOVE9NgfZZIR4Mq+r/YSQ3zkRXf
	 1L1ZkKkuOqd6VMbOzYVDUGmHTwzTEzqe2NfWs2Z9RupSe3KRICnHtCCmAjCtD8v33SQ3b
	 l0FpOWVXAFoks3xvQ5IRphkNW2XfdVSy30JJte2rqzgn6OWocvbTX7CbbNzrrvlnBgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rxSK7AbZQ8dDJEzDAtUez3QcLaqDq/mUaU05FUoPb60=;
	b=ytgL1iNeHkG7Dr5PlsQgQsAl8z4as4Wn2p4p1XTgBZXNhFFgt4h8H0M+WFuX4mXOaqkF
	 dEUWENLZrcMGCq+Q61eqpriO3Tj8jolnTMabRjWP7krTLcWKLcIHNplr35nK2epz1bmcP
	 ek3mTNv3DlAC11EUTNr0nDWjs7mqrgr0oGpB/PLstwh8xd5sakZu47sB2TnRaDP9svbQh
	 3jkhoY2zsLNgOiBxpPd0nx4OXJ5H8jI2Ed9U0YZrTXOp10YZXVoIIQNIkABURhRDjxTTs
	 qcko8cfSDf6fFHM4kBfdmmMdF7gW+YdqZm/aaQl167xX6nv7VeZN/jRWncVSz2DCDxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eU1jGhlQ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E89606A32F
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 16:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E89606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eU1jGhlQ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dee593f18so1177884f8f.3
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 08:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796402062; x=1797006862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxSK7AbZQ8dDJEzDAtUez3QcLaqDq/mUaU05FUoPb60=;
        b=eU1jGhlQLD1j80+AH5iJeneVsyPdu2oHEOPItv3tFTZ5TWK6dMtgvpSbHQbAldLI4y
         gsvvMqI5G353YuJfQisEV24i3ug/1f3la6ONBWsadYS3Tg4oynikTEywfMauhNuaQOhI
         2yq9j4SgaMEd/b2vNO3wtFI3faWinOcIrjCTsqNp4h6pnICqzNoRyakQJCGJmiVpFTCK
         xVhe+ldM7SKrbxWRXuDfAxmknRQ6lxsBUw71sPLQilhd7L1fGkX3oMORzZZjG3hlcVSD
         mbanAr0bbpvAPjJbI0xGnr7R0+vpneYut/EbD8+Y2dVDLo2NdK761uREZk8xzI9wieu1
         Hd2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402062; x=1797006862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rxSK7AbZQ8dDJEzDAtUez3QcLaqDq/mUaU05FUoPb60=;
        b=gsGU/i3gkrZcmM6W+cTZ5Dk8ZLR6oZ+sbzct3M1nuUjiv38F5W2qJpl+R1eQbPAL+R
         drrxcMWGFLikHKvw9OIG5s36prZeziFYazzY2dXmLAJr9IDwrikcWqbNQFHnnl1fzzea
         9QhjDcPXaJ8/V4TSWfKHse0D7jD/0UNk1V51TfNV90QT+57e49ehadQyihLtyu1vJIOI
         7U+VVTE+c7BE/+94utq6AedsyjtTj6MZ0jU5SIpYO1cFvSjEC/mZjdpRdnIPF9Sv0tBw
         /rJP/4qRpCehLBrMaTm7S5wZ+5Y0POF1TuRYujuiEqzU08wj24YzCGOHQr39iF1141UQ
         EZIg==
X-Forwarded-Encrypted: i=1; AL+hErGs+wsemvrVcYPtZwo2zOpiQC8rRrTIjWhGtmqJUFeSz5GR9ZMWurPnHda1rAE5QcFK0vU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzX64YOixhXKk6eUVuUQE93ximXjHxKfyKVF65/QPGyJqfsPUJ
	VxsMh0P5l7orMcIr0A4MxFec0ynwrvK6mXIHs9n+Vi62A9DIhlZqEoGM
X-Gm-Gg: AZFdTZcREhc8kVGumQJLgZVfsZ40ez0DbGhKSlxIx3sg9UbZDS4gcqroyvehHxnXfF0
	0F0xFzn7JJQX9UDpvHDTn/SZOoWiWos/jGlwUf7QJBdbk3dOc8e9MHALICKCIDcBt8OiktMxiSZ
	nY6tHBAffkNQEIvZe1CJU/5GeRJr93ONoNJ0zQ3X3LJOdhexAHxnoomuGDlhfNye3KGbUpQB99j
	T1fYVRdu3XO5Xufr/tuDYVDUFPLHzQs8808lCu0MqqMPIMMqpPHmNGeGpwbn0TlQvJN0HT2ETpn
	0+wzIRyjDN0Inz/aw5uBPePv+aakR4ZuanE9ebCE4CeTEwLGsGsVUBs2hsix0cdpDQklcGoVH7W
	4MU5fqjdgy3mV9gRQJYvMcWmoBJRtmldPXe/dgTGvejH01TzPNiwhnlWHvUp5RaEGy1TkqhTAgW
	NVUF/beA6OtNLO/UInDgV7/CGQsp+5CTPOJRCxg6dLPpP7ye6KJRSbvLdYVKlOYnvf/zTvLHRRK
	LLa9RlDsfYPgKwk4/dwKOo+9ErSwFEoZghcnvGE1UyhN09uI3a5Wrlbpcvbz58OltP50xpf8fPq
	ungFqIHEx9rbGkRT+jA4l6a7PFv0qB/5vx0=
X-Received: by 2002:a05:6000:4311:b0:4d0:6f3e:382b with SMTP id ffacd0b85a97d-4d1dd3aed96mr4848430f8f.0.1796402061444;
        Fri, 04 Dec 2026 08:34:21 -0800 (PST)
Received: from localhost ([2a01:4b00:d036:ae00:3cac:bfe6:82fe:6d6b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm6312570f8f.36.2026.12.04.08.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:34:20 -0800 (PST)
From: luca.boccassi@gmail.com
To: paul@paul-moore.com
Cc: andrii@kernel.org,
	ast@kernel.org,
	bpf@vger.kernel.org,
	casey@schaufler-ca.com,
	daniel@iogearbox.net,
	eddyz87@gmail.com,
	gnoack@google.com,
	haoluo@google.com,
	jmorris@namei.org,
	john.fastabend@gmail.com,
	jolsa@kernel.org,
	kpsingh@kernel.org,
	kuni1840@gmail.com,
	kuniyu@google.com,
	linux-security-module@vger.kernel.org,
	martin.lau@linux.dev,
	memxor@gmail.com,
	mic@digikod.net,
	netdev@vger.kernel.org,
	omosnace@redhat.com,
	sdf@fomichev.me,
	selinux@vger.kernel.org,
	serge@hallyn.com,
	song@kernel.org,
	stephen.smalley.work@gmail.com,
	yonghong.song@linux.dev,
	brauner@kernel.org
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter SCM_RIGHTS at sendmsg()
Date: Fri,  4 Dec 2026 16:34:05 +0000
Message-ID: <20261204163412.988198-1-luca.boccassi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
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

Hi Kuniyuki,

Is there any update on this series? It turns out it's something we really, really need in systemd as well...

Thanks
