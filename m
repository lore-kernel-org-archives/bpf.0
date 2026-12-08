Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689671;
	b=fRxXcXBjv0i+82F3eqcISQ7MfARWs0qgMnEx5+/kBOZ2udBerX2br6oug7CjZPAKcDOC
	 6KwD3ZJsIsdHxAh7y1uO+AnCIzU6nUOAcELUc0qDLqtHEhVR3RpgpFS9p5fCsvnQwg+3v
	 w+GPJyqyacbTANZ7hqclEKGyAzNbvW3vHDZMwoOUEx4m/8cFr9WZaqk7cVWkRn7tVqlNm
	 9bGotaLJhffc77O8cHMrphUGpyuRX5zb0P+AqkKbG92jEYZdlSNXku/DESTPt3dLLr2WX
	 2yjr2NBC4/54w+bykrxXrDras6oNwlA8L3ws4V5XQvKdJdLrWgry6evM67g+pioOmqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689671;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=52Pz9OCXS5Z+7F7teh26TKgNOiHgnKZQoCepH7aT3v8=;
	b=jkMUAlkPOluzBY4FjzyyhIbL5/0/74ElnHVNXmuSVTrPkC828o/fZg7msoYyajKY2AAR
	 K4FhnjhjrT2k3fp+YoJVDEiyRtjqpM662qsb9vBg30pAOheXz2kXQM4RQRxb2nI/YAwMy
	 1NDdDwlGG6KZpGE+Wo83YqDUxgFl3rq4DN6zTHIAg4yQgfWdlTmuuKs2SSn2/i8EJi/WU
	 0WMNAHj5/owqPABy8LsH1+iaxm+V5hSJdzmCgrIMREFvVcOg8id04uDuX2yOMCefogErT
	 Q7QgkTDbyiQw78Oplh3bqqqpwKxby6kclnhV+gxE8m0LNiOujpwsQzc9QijrmId0f8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hN4q2iST;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E83760A2614
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 00:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hN4q2iST
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5AB41F00A2D;
	Tue,  8 Dec 2026 00:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689671;
	bh=52Pz9OCXS5Z+7F7teh26TKgNOiHgnKZQoCepH7aT3v8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hN4q2iSTT1C9JX/3xbzi447lrag3hajAV440s619DJHsfcyR5wpcz0VfSKa03UqwQ
	 zPNcUHyMQemVuGnfxM3vONghsTZtUpHm6/8oAHuffJoce2Bgz9medqXaNKbRIWIXmG
	 FrDSEe6DzeTXwSrqwB4aibZffclwzmNYXi3s454TndQcte/56UrdD5Br6elGplngzU
	 HePqwrvftYKOj98G1VEbQsaaOUWxROfuNbD3GlgHBQX1X59RDv/e8JJJIFe9n1Aasu
	 /oyiw9s7a1w2drZ+B924lA1N6nFvak/8+hnwxXG4rUw4uZ8WDmiNESi92LoBluD/Aw
	 9ZIHVGDxa0zBg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id E998C780069;
	Mon,  7 Dec 2026 19:27:49 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 19:27:49 -0500
X-ME-Sender: <xms:BU8Xa9bWbucQemJDlW0_pe-agAfHcyeE_57D64YJpAeXqCII5mwfsw>
    <xme:BU8Xa_OQDJxy8fypYLOzC4Ki81CWt4dny5KRLUZIesXgE0vV8S7jqq0L5-kqlObiW
    f6lcg2DrtcpKuXj_-SjSIq8SP2AbHGO4oqDgEIxqoEX8PwtSSP3ols>
X-ME-Proxy-Cause: dmFkZTGLPm01HCBN0F6rdd8JvhLn4uxFbYkeoE31SnuNIEUZhhHgL3S0165a9XkWi2aMVk
    8rZXoRi59hzDjBqAbEZtQvitdMe+jEKAwWYVeGNyF/FwDA2TQ3/OAGbbF5v4L6Ta4B/+La
    MwCCH1+mWd2l2SLejnNzRcnuylRBJfdMeWSj8phGtbKhhZzlMDUe8xNlzQ8NB2xWHkxFVj
    PudPZKb/4KMw2PMp4/JJKH3mnMay7LVBK0MUr8E7DuF2KOkykBNtdiTuJeb+8FjfeLyiw4
    emhOw784hD78CngULix2GyDQbpKXpWcz0YLaBxsP4+5SkgTBCTV9vLnkNv9YN6ny/f1olQ
    kcaPh3lAr8NznXd3U70JmauEKDFTLOd6RX550aY+y7OXqTGlr0SiQVKJclrXGRc4Idz5H1
    8dIDhnF39qEirjULMSMY24CDiutIT79nC0XY+Y+r46BCwmWAOVqoZ9X8AOXu2b36G7KXTC
    yJ7HlobErG/guca+DiUFHEwhUcn6CrYr6jkHtti1uO0O968qtKDcxd+9/Ja2mG2mAt5wVg
    pFTjM9meApAD8V4Ydldry8r2vQmtbpZVCpu8CSHcI72jtBnAMRA+U4sL5SGfz9gtkkyIhj
    9RtSbSs+gYtjh2qPGztBcbTX7RjpX0bWVg4SADCh79Z+kGbHl7tI/+SwCvQw
X-ME-Proxy: <xmx:BU8Xa88hNBN1NoFhlKrFklVWw78RxSDZU8KFwXFQ6l1IOcDUzZ42mg>
    <xmx:BU8Xa6CU2Xqe7LTEWnjM2KXUowBV2CnE-AoasIRCYetufiCgTCwIZw>
    <xmx:BU8Xa-H_eerxvTWrGCkZtypGUviNthF68uA5R-TUfUko6VAExl00HQ>
    <xmx:BU8Xa5D7zlCLHvdxDozlxJQdAno1iD9UlcosQVoGR4dzQCG5UJlKsw>
    <xmx:BU8Xa3e9RSb4IVsEwbN7YjjTWo8uMYhhcdFSDhu3Iw78uTrdaZ3LImGo>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 94C91F6008B; Mon,  7 Dec 2026 19:27:49 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
From: Chris Mason <mason@kernel.org>
To: bot+bpf-ci@kernel.org
Cc: brauner@kernel.org,
 oleg@redhat.com,
 ast@kernel.org,
 daniel@iogearbox.net,
 andrii@kernel.org,
 bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 felix.kuehling@amd.com,
 amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org,
 peterz@infradead.org,
 mingo@redhat.com,
 kees@kernel.org,
 tj@kernel.org,
 bsingharora@gmail.com,
 eddyz87@gmail.com,
 memxor@gmail.com,
 yonghong.song@linux.dev,
 martin.lau@linux.dev,
 song@kernel.org,
 jolsa@kernel.org,
 emil@etsalapatis.com,
 ihor.solodrai@linux.dev,
 jason.wessel@windriver.com,
 danielt@kernel.org,
 dianders@chromium.org,
 kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev,
 linux-mm@kvack.org,
 martin.lau@kernel.org
Subject: Re: [PATCH v3 2/7] fork: make init_task the parent of idle tasks
Date: Tue, 08 Dec 2026 00:24:50 -0000
Message-ID: <1796689489.1.21264.0@kernel.org>
In-Reply-To: <655043a6853fd574bf7e18e565b09a110b5a1e18559023be48305ce7052c9f87@mail.kernel.org>
References: <20261207195925.14861-3-mason@kernel.org>
 <655043a6853fd574bf7e18e565b09a110b5a1e18559023be48305ce7052c9f87@mail.kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

On Mon, Dec 7, 2026, at 5:29 PM, bot+bpf-ci@kernel.org wrote:
> b637a328bd4f only added dump_cpu_task() and rcu_dump_cpu_stacks() for RCU
> stall reports.  It did not touch fork_idle(), idle task parentage or
> real_parent handling.
>
> The problem described is that fork_idle() lets idle tasks inherit the
> forking thread of PID 1 as real_parent, and that thread is not
> reparented when it exits.  That predates the RCU commit, and readers such
> as sched_show_task() or BPF programs are only the victims.
>
> Should the tag be dropped, or changed to the commit that made idle tasks
> children of the forking thread?

The stale pointer is older than git.  It looks like b637a328bd4f is where the
kernel started to read it: dump_cpu_task() passes idle tasks to
sched_show_task(), and that prints the pid of their parent.

-chris
