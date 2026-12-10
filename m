Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895854;
	b=bYprVLM12KVDuJJgQM8C6lpIrJs+5RXsjaTckcHacxQG/q7yt0011UYKWhp9EIt/aRzG
	 DEx0mLi1PdAzzNj6FLYO2jVJu0Tw8YU/0Nhj9LJAJ5eENKkgZEWloXBeUAHe/3dud6ikm
	 QUzuaZDKu8LJncqIvYiNhxza1QYc2asU/zPNALYxImr/YjLBkw3Z+odNEX6pfuY0h9Oe1
	 TDklvugPuUT4SF7+0SbLzJLcSt0yOukJNgSinrechsu1IdGSZRnRuUqsjGj7OgTMV0BEb
	 0lXXCjHQp1XCBFo2uxJNtKIrC5Y2MCxcSBLgltwDHLSRx9V9Jc/7cLnDsaf08tiTLiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895854;
	h=DMARC-Filter:DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=EcnuvgMLulO7P1z79e7zh3Y0NZZPvVYwvg0BvVh8BpI=;
	b=aeAbTpXSJW0nNWkDent0O8KSdXQxjoeGky08EIbX30LpismDwSOxKpDJXIiR44i482Zw
	 pUxkFQZLq84iueznRUiPjIkAPpzyjF+JpQDJRrzFZVF0K6rL4GXc+wSbcTLPPDoGiimPj
	 O+H/22/pUBVRf0a1Xk2SMFWIejiyRpQ738Vr0YzvnKXrs3wqzRJfcWUUjlBPRKI7p4OtX
	 APvJAPs97qz6IhH0AOVg75Z3pNFRfh/nnSy0Ml+Jqy3jHoVTJfaNarm+Wy7lPYjwv5sHL
	 yga0c9s1CrhSsa+72yXVmd4auFUOZ/WeonqEB77itzNDfMD0elrFILeKXcw9Rk93QnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=korsgaard.com;
	spf=pass smtp.mailfrom=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=Jzv89TtS;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD71C606A339
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 09:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD71C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=Jzv89TtS
DKIM-Signature: a=rsa-sha256; b=Jzv89TtSdO/zomfqYNuzHu4gLeTZZktrVAwLOXtg0JpfQiAoawY/2ymR3B0aC/vqDZ8XpP63MJ8Dqnym2T03A4Q7ScQeatROsox8Y+DzexyfhcbQb8I+xUG1cW4Nvazf5gvl5C7JtYKrrj0MFf2IM1UwvBLHhsU0ElWEhXy6uy6XfpkAQkmG4GGiAQtbOwwPWq/FiMJOSeLxGnajla2KQBH/8iS4aBRMbgO4rruaCMPYHGbYi0H8jZoaT1f8SS1jIOTO89d89EmG1lKMa/XH+Nti9VYpJ3uEU5xCruE+f2NgVbKgWk95wy+1FVkuHVpQJhRa6sNG1B3kABQmgcZpEQ==; s=purelymail2; d=purelymail.com; v=1; bh=Skp2ICEkadYGaKHMedEj4v6xV9sfMCh5XUJ4ZjmaQAU=; h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: bpf@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1113601586;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 10 Dec 2026 09:42:44 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
	(envelope-from <peter@korsgaard.com>)
	id 1xbafj-00000002nrt-1Pwq;
	Thu, 10 Dec 2026 10:42:43 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Lee Jones <lee@kernel.org>,  Jiri Kosina <jikos@kernel.org>,  Benjamin
 Tissoires <bentiss@kernel.org>,  Filipe =?utf-8?Q?La=C3=ADns?=
 <lains@riseup.net>,  Bastien
 Nocera <hadess@hadess.net>,  Ping Cheng <ping.cheng@wacom.com>,  Jason
 Gerecke <jason.gerecke@wacom.com>,  Viresh Kumar <vireshk@kernel.org>,
  Johan Hovold <johan@kernel.org>,  Alex Elder <elder@kernel.org>,  Sasha
 Levin <sashal@kernel.org>,  "Mario Limonciello (AMD)"
 <superm1@kernel.org>,  Kwok Kin Ming <kenkinming2002@gmail.com>,
  linux-input@vger.kernel.org,  linux-kernel@vger.kernel.org,
  linux-usb@vger.kernel.org,  greybus-dev@lists.linaro.org,
  linux-staging@lists.linux.dev,  bpf@vger.kernel.org,
  stable@vger.kernel.org,  Jiri Kosina <jkosina@suse.com>
Subject: Re: [linux-6.12.y 3/4] HID: core: introduce hid_safe_input_report()
In-Reply-To: <2026121009-landfall-pronounce-be9d@gregkh> (Greg Kroah-Hartman's
	message of "Thu, 10 Dec 2026 09:54:20 +0100")
References: <20260601083642.908433-1-lee@kernel.org>
	<20260601083642.908433-3-lee@kernel.org>
	<877bhhy1tg.fsf@dell.be.48ers.dk>
	<2026121009-landfall-pronounce-be9d@gregkh>
Date: Thu, 10 Dec 2026 10:42:43 +0100
Message-ID: <87zeudwjxo.fsf@dell.be.48ers.dk>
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

>>>>> "Greg" == Greg Kroah-Hartman <gregkh@linuxfoundation.org> writes:

 Hi,
 
 >> What happened to this? I do not see it in linux-6.12.y yet, and without
 >> this USB HID devices sending reports shorter than their report
 >> descriptors are broken since commit 0a3fe972a7 ("HID: core: Mitigate
 >> potential OOB by removing bogus memset()") was backported (in v6.12.114).
 >> 
 >> Same for linux-6.6.y since v6.6.160.

 > This commit is in the 5.10.273 5.15.224 6.1.191 6.6.160 6.12.93 6.18.33
 > 7.0.10 7.1 releases.  Odd that there are two git ids in it so did our
 > scripts get confused somehow?

Ups, sorry about the noise. I looked by hand, and got confused by the
fact that this commit was backported earlier (v6.12.93) than the commit
it claims to fix (6.12.114).

I'll have to dig a bit further to figure out what the issue is then. I
see that short HID reports are now dropped with:

hid-generic 0003:0600:01CA.002D: Event data for report 125 was too short (1023 vs 31)

On Debian 13 (v6.12.121) but NOT on Ubuntu 7.0.0-43 (which is 7.0.14
based).

-- 
Bye, Peter Korsgaard
