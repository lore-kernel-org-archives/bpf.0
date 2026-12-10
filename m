Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897786;
	b=NIoFK7EeiwtfYxTWNBwjkHVWydBkC5XtJQC7NO8uXwz6HIU/59GErUlpRHqVsvLJfTDD
	 8I/zJfxVrxTo03gMV7+nTg6ltsV49oK1gV7vQZnVTCBpIcoxnnRkSrvR2tKb4TGE8/sk3
	 0r52pipWmVL/UdpEGTBwySUfM5OQvPimBwsdY652r3Z2NDYugy2awFLu4J0CcEtb1Fyqv
	 LUdEdAcsAKJB6uVvQ+nT655XjFVDKIlEx1Ytob5E6rrQnbO/qVvcClS0oq8ZjSL8XInRO
	 urjCc33nTzOD8S7qXKmbjKbf7oSFi2cSjGIrt1YLNjhCy6Gfx2XfJSYR9QgJqI5pveg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897786;
	h=DMARC-Filter:DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=7jP3t+mAB0g/CdIRmKA4XXU/v6y/y+2Arz0mfmbVPUQ=;
	b=Z+3mkBd1hfyiv8vW7w4d2CynxHfb3b1Djk70ylIliWVFMZdGTdtFFqRx/vLP0RG0K9NO
	 SS4nUoAY6lmbzCoGsYdFu8LcqrdgmS2RG1AyiUj2ZgyBBHBs19gYI8xmt6J8CRQD/3eps
	 bPJgcpv9b0I376Z24sslzhMP9NImeg4dq7FUDzazrdjo80eKSTnL68RDsScBA3e0Jbsg6
	 L2Vczqv5kDQFHOvkfxvAa9/n92SRsECMawVMV7B2U5/sL1tDObAf3wY4CWMqG+irBPcd4
	 A13NxyX6J0HJ41J4WbtFV/hKds0QVmIW+RcqRYXowYjuRoZ/Iqvd6gN75q8EIx+2uoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=korsgaard.com;
	spf=pass smtp.mailfrom=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=pkCvtfBQ;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1340606A33E
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 10:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1340606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=pkCvtfBQ
DKIM-Signature: a=rsa-sha256; b=pkCvtfBQB8XErfrnLppO0yejz5VLx9v15plqZdT2XTf8ysZVVWmQHmN9//eOwpohhUF+GadK126quL3gkCNFR97dzIbhP744On45UkXvfXiOpD35LI4Mzl0lQtQXF+C30lfG8bIBAQK90tzTHwrv1ucl/jTL5DXCr6P2WyRbYmCyaz+6nk5uoxfF8tI7KcJIXMG1oIvemexqytKGyjEM/uGWJ/PWUFba21altEc1yQzkTRX86jbLqa1Yg80GOWyXFlhRUzQpz1dRrmwYaypo/gWEMst20OB0nv94AvFIasrUArrMFi71tnMHlE+MLqCxf4gcXkRcP2Fn6zO/pUnzsA==; s=purelymail2; d=purelymail.com; v=1; bh=e5dBii7Uru5x6u07gyu8AX68vlgm4y3mHEbI0oTfq8w=; h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: bpf@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 500741295;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 10 Dec 2026 10:15:49 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
	(envelope-from <peter@korsgaard.com>)
	id 1xbbBk-00000002qJP-0QT2;
	Thu, 10 Dec 2026 11:15:48 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Lee Jones <lee@kernel.org>
Cc: Jiri Kosina <jikos@kernel.org>,  Benjamin Tissoires
 <bentiss@kernel.org>,  Filipe =?utf-8?Q?La=C3=ADns?= <lains@riseup.net>,
  Bastien Nocera
 <hadess@hadess.net>,  Ping Cheng <ping.cheng@wacom.com>,  Jason Gerecke
 <jason.gerecke@wacom.com>,  Viresh Kumar <vireshk@kernel.org>,  Johan
 Hovold <johan@kernel.org>,  Alex Elder <elder@kernel.org>,  Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>,  Sasha Levin
 <sashal@kernel.org>,  "Mario Limonciello (AMD)" <superm1@kernel.org>,
  Kwok Kin Ming <kenkinming2002@gmail.com>,  linux-input@vger.kernel.org,
  linux-kernel@vger.kernel.org,  linux-usb@vger.kernel.org,
  greybus-dev@lists.linaro.org,  linux-staging@lists.linux.dev,
  bpf@vger.kernel.org,  stable@vger.kernel.org,  Jiri Kosina
 <jkosina@suse.com>
Subject: Re: [linux-6.12.y 3/4] HID: core: introduce hid_safe_input_report()
In-Reply-To: <20261210091803.GX12361@kernel.org> (Lee Jones's message of "Thu,
	10 Dec 2026 09:18:03 +0000")
References: <20260601083642.908433-1-lee@kernel.org>
	<20260601083642.908433-3-lee@kernel.org>
	<877bhhy1tg.fsf@dell.be.48ers.dk> <20261210091803.GX12361@kernel.org>
Date: Thu, 10 Dec 2026 11:15:47 +0100
Message-ID: <87tsklwiek.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

>>>>> "Lee" == Lee Jones <lee@kernel.org> writes:

Hi,

 >> What happened to this? I do not see it in linux-6.12.y yet, and without
 >> this USB HID devices sending reports shorter than their report
 >> descriptors are broken since commit 0a3fe972a7 ("HID: core: Mitigate
 >> potential OOB by removing bogus memset()") was backported (in v6.12.114).
 >> 
 >> Same for linux-6.6.y since v6.6.160.

 > How are you looking?  I see it everywhere.

Yes, sorry about the noise - I got confused by the fact that this got
backported before the commit it references in its Fixes tag.

I started looking because I have a HID (-abusing) device that sometimes
sends short reports, and those are now dropped with:

hid-generic 0003:0600:01CA.002D: Event data for report 125 was too short (1023 vs 31)

On Debian 13 (v6.12.121) but NOT on Ubuntu 7.0.0-43 (which is 7.0.14
based).

Any ideas?

-- 
Bye, Peter Korsgaard
