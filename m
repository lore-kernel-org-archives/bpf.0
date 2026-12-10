Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941811;
	b=a1FGd/aqU6LtH6VqHt5hs5Ws6BeV/XEXkNoDlDuR0tm7uxSwvtqCrrJe1hFXPxtkGbwx
	 IeeSjhzaG/sFRBqTva6X6rI0pG6aOtZWFKNiLvc4iqc70wxggyOXXe027ULsKHlGW41bh
	 P6kDROmShzOA6ElD1rOg3Hbyplk7Av9mhQLnMuWtSMhcIpW2B2bpklFEo3ZQ4Q3ov6HtC
	 ZaxnhXk2Fa+t6hPvgtPGaMiqP489a2RKhgdwOa3Z7UwtjoUz2+k5Fv46lz5k2wquGS+CD
	 Hcol1NkFqZ70XZgqWKEPJ0x/zEyZ3vhEktb1bVuSRYjKzaVHmZ8y1o0tN6aZK3crZXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941811;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=pHN1QMTBwpp29e1E3MsUWe/26hWJFS/iRAzgptSjkzw=;
	b=uVbcjvFQ927FuoZOxTUCBXoewsUlcZoJoy4aHEpSJIpi2meVP+EiE7MkwzBJ7vjp8Yuz
	 CBYyIpjhonaG6CuAV7qDylelR2ThAQE8prjxB8pizz+lsNdNT7YK8US4tAZN9FOLyWFnQ
	 oR+4kp2sBEG4Wsgghe0x+iB+GwNVvUkDlLSF90WXHeDPDaP5PDlYyzfG0LV5W63rpewLI
	 jTBBiW1hjwu70jfJhCjATSKop3l8erB0nD5sy23kgKVq4CrmfvLb3N4Y71DCgd4oh3Bff
	 ZgsVhMwPvkFdcoyVBtOJlWoRLG/WzWrVtIVupN7F+jo9fRqAXq57o4MoZB0k3y5twwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DlPUjTgP;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C481606A331
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 22:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C481606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DlPUjTgP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796941809;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pHN1QMTBwpp29e1E3MsUWe/26hWJFS/iRAzgptSjkzw=;
	b=DlPUjTgPeN4TGQ4GDohnDzXppkEVIKAiZxDvpwvtsuIigs+0D2UVGm088XjwlBTNq91DHs
	VAUUPDHYX2/+kr9jeNJkA+nQOMvTEfqpX9lgoX7ivAVVdMK/VYNklYnj87/qzlHyEUibCO
	jCCNyWlKUuXw/WhEJjdDPPzBYg+l+9k=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-396-1kQzNPddMlC8fTFZKD6N0w-1; Thu,
 10 Dec 2026 22:30:04 +0000
X-MC-Unique: 1kQzNPddMlC8fTFZKD6N0w-1
X-Mimecast-MFC-AGG-ID: 1kQzNPddMlC8fTFZKD6N0w_1796941803
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 02D841956042;
	Thu, 10 Dec 2026 22:30:03 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A50E6410;
	Thu, 10 Dec 2026 22:30:01 +0000 (UTC)
Date: Thu, 10 Dec 2026 17:29:59 -0500
From: Joe Lawrence <joe.lawrence@redhat.com>
To: live-patching@vger.kernel.org, bpf@vger.kernel.org, jpoimboe@kernel.org
Cc: Seke Kazuru <kazuruuni@gmail.com>, mbenes@kernel.org, pmladek@suse.com,
	song@kernel.org, peterz@infradead.org
Subject: Re: [PATCH] objtool/klp: Add test for computed-goto jump tables
Message-ID: <axsn54AB-b0064ap@redhat.com>
References: <aw3hwnJKWXXF8KUE@redhat.com>
 <20261201151430.1712-1-kazuruuni@gmail.com>
 <sashiko-outbox-243568@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-243568@kernel.org>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On Tue, Dec 01, 2026 at 03:22:51PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] objtool/klp: test-computed-goto-table.sh fails due to
>   correlated jump tables
> --
> 
> commit 97b09a5c42cefb33596dc72561fccb7f73672b2a
> Author: Seke Kazuru <kazuruuni@gmail.com>
> 
> objtool/klp: Add test for computed-goto jump tables
> 
> This commit adds a livepatch diff test and fixture covering static local
> computed-goto jump tables when label offsets move or remain unchanged.
> 
> Link: https://lore.kernel.org/live-patching/CAJATrkz6CgsaAFjeGT_1TuUTxrpVYEo=9rGuobnhpU-LPxv_dA@mail.gmail.com/
> 
> > diff --git a/tools/objtool/tests/generic/test-computed-goto-table.sh b/tools/objtool/tests/generic/test-computed-goto-table.sh
> > new file mode 100755
> > index 0000000000000..46789654c9910
> > --- /dev/null
> > +++ b/tools/objtool/tests/generic/test-computed-goto-table.sh
> > @@ -0,0 +1,137 @@
> 
> [ ... ]
> 
> > +	run_diff
> > +
> > +	assert_patched interp
> > +	assert_not_patched other
> > +
> > +	# The table is the patch's own copy, pointing into the new interp
> > +	# (klp diff names it by the function symbol, interp + <offset>).
> > +	assert_no_klp_sym "$table"
> > +	assert_symbol "$table"
> 
> [ ... ]
> 
> > +# Labels move: rejected as "changed data" today.  Unconditional, so the test
> > +# can never skip as a whole.
> > +check
> > +check -DANNOTATE
> > +
> > +# Labels stay: the silent case.  Built last, since a compiler which moves a
> > +# label anyway can only skip it.
> > +check -DSAME_SIZE
> > +check -DANNOTATE -DSAME_SIZE
> > +
> > +# The same in a module: the state it shares is the module's.
> > +MODULE=klp_test_mod check -DANNOTATE -DSAME_SIZE
> > +
> > +pass "computed-goto table carried with its function, whether or not its labels move"
> 
> [Severity: Medium]
> Should test-computed-goto-table.sh use xfail or be paired with the
> corresponding tools/objtool/klp-diff.c fix so it does not break the
> objtool test suite?
> 
> Without a change in dont_correlate() / is_uncorrelated_static_local() to
> leave static local computed-goto jump tables uncorrelated, correlate_symbols()
> pairs orig.o's and patched.o's jumptable symbols.  In the segments where
> labels move, mark_changed_functions() rejects the table with "changed
> data", causing run_diff to fail; in the -DSAME_SIZE segments, klp diff
> emits a .klp.sym reference to the original kernel's table, causing
> assert_no_klp_sym "$table" to fail.  As a result, running
> "make -C tools/objtool tests" fails unconditionally on every run.
> 

Right.  Let's not fiddle with w/XFAIL when we can just tack it to the
end of the patch(set) that solves $SUBJECT.

Josh -- what do you think of the original problem and Seke's proposed
solutions [1].

[1] https://lore.kernel.org/live-patching/CAJATrkz6CgsaAFjeGT_1TuUTxrpVYEo=9rGuobnhpU-LPxv_dA@mail.gmail.com/

--
Joe

