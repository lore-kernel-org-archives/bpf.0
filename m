Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076311;
	b=A1fE/t9Rgv2QuWIqC4S/Jy1D6IrdYhUQlmYq3veXlYTigyV70CEdDhb7fNNxiBlrKe+2
	 zSximYgn6MtXZRG2in5rHLZAdyxzo5fMZ/a6MyLl6y5uKHivEIUeCBsrneiFGok0O5Z0p
	 R3S4njJP+D+JR9pPdGOGrKAP7sNGGsR7/Lfi3buMRLCiXcnMPiMiLla8yRw6/hzwiry5O
	 O5xJBbjkugcp6HNbyFuQWLPLDtwQoHAeHEPT09AoMeLiq/HKHakLj6cKlmwkrf9rppD3W
	 WytAgwVYpBMzb3LeZZEB282U5bv1AmwRN1A2OBQK09WR8RuDWqJBpnRI6TOb2zhCG/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076311;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=8aqcbr4P6vcJ0d9S4Q7m4yn1auZeBSpXTuDPLhP+3GM=;
	b=mp3+UExItMPdpSHpoi4dmHfNyoewNoMzW+fOr7QH4A+pKXu60RFnW2C5IseP+7kuDdZc
	 IE1VcGcUSqLmT1sNpy9sS0go59vWMce0yH1nqwV6QF3wUDveyYPJ6wd8pu3vKCvp1EjkX
	 DPV5F7WCab9Y51rx2HMACbV5vJFVhYFgROjHBDUtey3G4Gh52AyRcxyggGizFQUDA5u0+
	 IKq1NbSqUiqTpMr5UL5m1K7VUmRxEijeA8Or/DT2ALO0hShlT1OVjEmWLJnZIpJvj4ZxX
	 kPi8So7wD4G4XbCTIVFhdEC8OqTT/IMaTqkA5DLH6ub+7KPeQKnF1b/iM2VonZIZ0Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pmb3r+0b;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZAlxaB+L;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=d5Trxzqf;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1nVsf13g;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213A4606A320;
	Mon, 30 Nov 2026 22:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 213A4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pmb3r+0b;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZAlxaB+L;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=d5Trxzqf;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1nVsf13g
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B35D51F814;
	Mon, 30 Nov 2026 22:05:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796076308; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8aqcbr4P6vcJ0d9S4Q7m4yn1auZeBSpXTuDPLhP+3GM=;
	b=pmb3r+0b67XHr1COeMIra4Sx/MyI0aQzawtY8DA9pzk6GOwB0+2W8+Y5oX70Dt4KNtF4ui
	09LlDP+A8jGXWtS7P0Gl4knqP3tjPl6wLcavvLxWOgv8oZCfU2UpkjyYJgbVOSPNgMh13z
	8lCtTNbaBsihEnn0A9L5Qjxkyp/t0nU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796076308;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8aqcbr4P6vcJ0d9S4Q7m4yn1auZeBSpXTuDPLhP+3GM=;
	b=ZAlxaB+LtB7g6TDeQ2bsS+sVsrZeCsXOEPR7MSDGKJ3trdcWg5Ir2aGu8O5F/hfmfU0Df/
	pOUym5od94gyIABQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=d5Trxzqf;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=1nVsf13g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796076306; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8aqcbr4P6vcJ0d9S4Q7m4yn1auZeBSpXTuDPLhP+3GM=;
	b=d5Trxzqf6j5xc2OLORXy/+flswFTRBL6Cc+y6mA+vwdvdo47jTlfb2k/clufJYx3DCuEKK
	iGLxfYXZgr+wXqm3Upsvw+YjJQjak3YTLt0eJlVr0s/5BJHirIthW7mcWc6mV6dDtnOm9J
	LNDN8mXY5jJ+gzZ6TKWZ96A+dEhVZug=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796076306;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8aqcbr4P6vcJ0d9S4Q7m4yn1auZeBSpXTuDPLhP+3GM=;
	b=1nVsf13geuLxCawHTFBwf6RywEOGJe2VJt2Zj2R0n/a2O8gu+KYNNmM58aTg8q8A4TEJ7t
	4Uv/J9pgLftDWpAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CD57613326;
	Mon, 30 Nov 2026 22:05:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Byk7JxHzDWtaXgAAD6G6ig
	(envelope-from <fmancera@suse.de>); Mon, 30 Nov 2026 22:05:05 +0000
Message-ID: <24056ab3-ce52-4063-a47e-d9c035dee2de@suse.de>
Date: Mon, 30 Nov 2026 23:03:29 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v4 04/16] tcp: move protocol agnostic TCP
 functions out of tcp_ipv4.c
To: kernel test robot <lkp@intel.com>, netdev@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>,
 Willem de Bruijn <willemb@google.com>,
 John Fastabend <john.fastabend@gmail.com>,
 Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen
 <jiayuan.chen@linux.dev>, bpf@vger.kernel.org
References: <20261127171824.27362-5-fmancera@suse.de>
 <20261130212921.KnXCWQHj-lkp@intel.com>
Content-Language: en-US
From: Fernando Fernandez Mancera <fmancera@suse.de>
In-Reply-To: <20261130212921.KnXCWQHj-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spamd-Result: default: False [-12.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[15];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[lists.linux.dev,davemloft.net,kernel.org,redhat.com,google.com,gmail.com,cloudflare.com,linux.dev,vger.kernel.org];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,intel.com:email,01.org:url]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.00
X-Spam-Level: 
X-Rspamd-Queue-Id: B35D51F814

On 11/30/26 9:35 PM, kernel test robot wrote:
> Hi Fernando,
> 
> kernel test robot noticed the following build warnings:
> 
> [auto build test WARNING on net-next/main]
> 
> url:    https://github.com/intel-lab-lkp/linux/commits/Fernando-Fernandez-Mancera/ipv4-introduce-CONFIG_IPV4-to-decouple-the-IPv4-stack/20261127-181746
> base:   net-next/main
> patch link:    https://lore.kernel.org/r/20261127171824.27362-5-fmancera%40suse.de
> patch subject: [PATCH net-next v4 04/16] tcp: move protocol agnostic TCP functions out of tcp_ipv4.c
> config: i386-randconfig-2302-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130212921.KnXCWQHj-lkp@intel.com/config)
> compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
> sparse: v0.6.5-rc1-21-g84ec0658
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130212921.KnXCWQHj-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261130212921.KnXCWQHj-lkp@intel.com/
> 
> sparse warnings: (new ones prefixed by >>)
>>> net/ipv4/tcp.c:6466:41: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const *data @@     got struct tcp_congestion_ops const [noderef] __rcu *tcp_congestion_control @@
>     net/ipv4/tcp.c:6466:41: sparse:     expected void const *data
>     net/ipv4/tcp.c:6466:41: sparse:     got struct tcp_congestion_ops const [noderef] __rcu *tcp_congestion_control
>>> net/ipv4/tcp.c:6592:45: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const *data @@     got struct tcp_congestion_ops const [noderef] __rcu *extern [addressable] [toplevel] tcp_congestion_control @@
>     net/ipv4/tcp.c:6592:45: sparse:     expected void const *data
>     net/ipv4/tcp.c:6592:45: sparse:     got struct tcp_congestion_ops const [noderef] __rcu *extern [addressable] [toplevel] tcp_congestion_control
>>> net/ipv4/tcp.c:6596:50: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct tcp_congestion_ops const [noderef] __rcu *tcp_congestion_control @@     got struct tcp_congestion_ops * @@
>     net/ipv4/tcp.c:6596:50: sparse:     expected struct tcp_congestion_ops const [noderef] __rcu *tcp_congestion_control
>     net/ipv4/tcp.c:6596:50: sparse:     got struct tcp_congestion_ops *
>>> net/ipv4/tcp.c:6467:41: sparse: sparse: dereference of noderef expression
>>> net/ipv4/tcp.c:6467:41: sparse: sparse: dereference of noderef expression
>     net/ipv4/tcp.c:6593:45: sparse: sparse: dereference of noderef expression
>     net/ipv4/tcp.c:6593:45: sparse: sparse: dereference of noderef expression
> 

As mentioned on the cover letter these errors are not introduced by this 
patch. I would prefer to address them in a follow up patch. Please, let 
me know if it is preferred otherwise.

Thanks,
Fernando.
