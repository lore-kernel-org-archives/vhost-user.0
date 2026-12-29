Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548030;
	b=by1vOa4fBSuOdrA3qdjdnqIM7adg0g7pWqiWAjgfph9m9qVM+Mo3gqAVHY7/NA7X8D/Y
	 v4zrdXEJX+/Pl3k4Q/Ow8mfmb3mCEAgpQ2kSwspNkJwhYdn8gqvliJCCtaMJxe6FPiuWg
	 pyRpHb3jWe4CxKL2FlIdjPOx7RBFkwZxwykWhy3F36gMhUhLAPX/JTpI8WiLy9yVr0+FG
	 hrG/4ksnSUBkkT1/q5ZYE7nG+qkYlljmz9BG1+txC9ccUUBDWht/BtgHYi0Ivyv/Pibkn
	 ulaqiHUPjxUQyWkCCyEruQAdJk1qvGYzCjJkRGCb/yKtmmAUoYKpjkmA4v/MWGldrsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548030;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=iZbrHPNQ9OmfEHjzOXoaUgb3F8/aoZNoJRr3uI2ieTg=;
	b=dDlsCUcFBFdnKw7xjRAExLVOg+xDF8gZo6sjVrsav/DUP1mPJlg+KqdUjRFhv5Nqhtz4
	 kHb+vml+1FYCvNB+k7xRK6fqbhyUtTUgiiMWVP3QkWY7TqEuEZcMarLWTWZcFpDmhi56a
	 l6tQMkJU/qlxdLobKHSzkJcsQhGo07Z4VpAupv8qFtY0oxh2MyvXjPi+HkwUANJjYOfIC
	 y+PKlcwJKnFG9+huLhONsg60RrOWBf3MssWz4Kf/aYK96ryuzkLkBT4k7zXD+W8s5eJpE
	 U2MevedGU8X+FZtSixafE4bbjwsOUbNLb3m3NEnfEyTT0ElHOQWXySlegNSQHnggOsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RaO8QKWZ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B014606A31F
	for <vhost-user@lists.linux.dev>; Tue, 29 Dec 2026 12:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B014606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RaO8QKWZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798548028;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iZbrHPNQ9OmfEHjzOXoaUgb3F8/aoZNoJRr3uI2ieTg=;
	b=RaO8QKWZT5u4JhgdC0kLu23M5pRQpnGJfO4fe54GkIIvXMvOSizr0HulCd19ZoVBZFig0L
	q5ur960lc8VFvXQeb3txd9R2UAAJAOKG2H5vpMAkntVih4sZfrsj7TuxKWKBOLDNlr7Ec9
	lBTc1LYJlKqHI8k80wFTIabTfvIcwSc=
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-221-uEZcMIX4OtaeP-bEJySnQQ-1; Tue, 29 Dec 2026 12:40:26 +0000
X-MC-Unique: uEZcMIX4OtaeP-bEJySnQQ-1
X-Mimecast-MFC-AGG-ID: uEZcMIX4OtaeP-bEJySnQQ_1798548026
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc4d101c94so2274206a91.1
        for <vhost-user@lists.linux.dev>; Tue, 29 Dec 2026 04:40:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548025; x=1799152825;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZbrHPNQ9OmfEHjzOXoaUgb3F8/aoZNoJRr3uI2ieTg=;
        b=n6Hpb+bJi6foRgnlUL8YhryzLgxeCLN7SvZihRLKJKYSmziXiOCfSFPOIHH4utQDdp
         s6/FXbe/MhVCoR7O/Gim9EVaEiW66cYfZRs7m7W8UW/mQ8s5+xGllyg6UVcoMKf/npUC
         hMFU3XGpfp1dDSIAws1y0RAdDLPCgBQRuWmXsfCVIZ2vVP7i3VbkLAgnZsnzrvsI22eS
         2Ie3bxUVN4Uu3hJp7XemoU/lYzmMojCDGxl7D0HkmmqvhUcoGRG9ceolxqX3UnczOdHn
         blTqoRGWx/jBdN5rZGBLADKKD/hi7t4Jp5Ed9tikoxBsC04B0OOIJpDg6IxRinZMG+17
         Dp3Q==
X-Forwarded-Encrypted: i=1; AL+hErH2ZprZsxqMplaR7e+owcVIVWAIdvCXMCyQ1BCGHqgdA+tuozYVjpIMJIU5rduyLVGsHlTxIPAChLDY@lists.linux.dev
X-Gm-Message-State: AB4q+uHNQaqs1M/nN5cn6yds0L73QgDWhm2gwEG0YvkON//u4aws+en/
	HRrIfpjjEIqb1Ni2g5bpMtKf3MhlSYWIwwYVpVBAk1XkISS2oB2cM0SKRISz5qrw9woZAwO4v2l
	y155jdTV1uIySt/QJcR2oaesEPnhReIycKyQuyeama0RMx1gi8q8+qxuHNRV6ta4Q0hseh9c/8z
	xk+6jetMDqeZvjAFJEgzNZh8zk+2ETQIkyTh3wpw==
X-Gm-Gg: AZFdTZdj1S9IIDixw7wRxbf0gOUO8P50eS1rnCcwMNu5HjXCoX9DeLOptk9r4eceFST
	dTc3pDjrOlrnisheJjLGnzUQl7pI6vuHw2gVHH83DetJy0up00862Q87jeT10T2UDsC/6vVAykG
	M0TfWfRDX0IfVUgKLHx6bQP7cxia29XsD43Cxf9bV+U6S0/xzD3AX7feqoJdr7osq+G4A4YRUxh
	GgKu0rBaldV5dF4DIcLXGa9/ewWOAkKmQYEsDAMMaKdGheS68/qo8VQiSUvJx0czNzDMdhpo9z0
	D6qvNWYaX5HV
X-Received: by 2002:a17:90b:5903:b0:3bb:e710:32f7 with SMTP id 98e67ed59e1d1-3bc210545c4mr11940055a91.38.1798548025416;
        Tue, 29 Dec 2026 04:40:25 -0800 (PST)
X-Received: by 2002:a17:90b:5903:b0:3bb:e710:32f7 with SMTP id
 98e67ed59e1d1-3bc210545c4mr11940033a91.38.1798548024897; Tue, 29 Dec 2026
 04:40:24 -0800 (PST)
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
 <20261210-issue-4848-v8-11-a95201970bb0@redhat.com> <c10c1f42-0202-4ede-a574-a498a4847231@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <c10c1f42-0202-4ede-a574-a498a4847231@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Tue, 29 Dec 2026 16:40:12 +0400
X-Gm-Features: Aa3M54pX3vizGxZs5VAF4rpvZSZMinwFwq4VqZ1PerDz5NzgmXRNZMrLgcXuF6A
Message-ID: <CAMxuvaygXJpR01u7PJgwHMTCvxgt+zZY8E_QxRzY6VKdTbYdpw@mail.gmail.com>
Subject: Re: [PATCH v8 11/22] docs/interop/vhost-user-gpu: document socket lifetime
To: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Cc: qemu-devel@nongnu.org, Dmitry R <rdmitry@taktcycles.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>, 
	Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, vhost-user@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gMdEGbHe5tBcafkIu2LA-rq4gfKOF3uPPStW-Dw1z-o_1798548026
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

hi

On Mon, Dec 28, 2026 at 2:29=E2=80=AFPM Akihiko Odaki
<odaki@rsg.ci.i.u-tokyo.ac.jp> wrote:
>
> On 2026/12/10 21:59, Marc-Andr=C3=A9 Lureau wrote:
> > The protocol does not say whether VHOST_USER_GPU_SET_SOCKET may be sent
> > more than once, nor what happens to outstanding replies when the device
> > stops. QEMU sends a new socket on each device start, and a front-end
> > may also keep the socket across a restart, so the back-end has to
> > replace the socket and discard stale replies.
> >
> > Document both cases.
> >
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
> > ---
> >   docs/interop/vhost-user-gpu.rst | 18 ++++++++++++++++++
> >   1 file changed, 18 insertions(+)
> >
> > diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-=
gpu.rst
> > index 6e65a1b78741..0c9aafb1b46e 100644
> > --- a/docs/interop/vhost-user-gpu.rst
> > +++ b/docs/interop/vhost-user-gpu.rst
> > @@ -187,6 +187,24 @@ New messages and communication changes are negotia=
ted thanks to the
> >   Communication
> >   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > +Socket lifetime
> > +---------------
> > +
> > +The front-end may send ``VHOST_USER_GPU_SET_SOCKET`` more than once,
> > +for example on each device start. The back-end must then stop using th=
e
> > +previous socket, including any reply it was waiting for.
> > +
> > +A new socket resets the protocol state: no protocol feature is
> > +enabled, and the scanouts, DMABUFs and cursor set on the previous
> > +socket are dropped. The back-end must negotiate the protocol features
> > +and set the scanouts again on the new socket before updating them.
>
> This requires dropping scanouts, DMA-BUFs and cursor state on socket
> replacement, then setting scanouts again before updating them.
>
> Neither implementation does this:
> - The frontend retains its display state across stop.
> - The backend replaces the socket and negotiates features without
>    replaying scanouts.
>
> I think it is simpler to limit the scope to the pure protocol and to
> leave the frontend and backend state manipulated with the protocol intact=
.

v9 drops scanout, dmabuf & cursor state requirement. The doc now only
says that protocol features must be renegotiated on the new socket.

>
> Regards,
> Akihiko Odaki
>
> > +
> > +When the device is stopped, the front-end may close its end of the
> > +socket or keep it for the next start. If it keeps it, replies to
> > +requests sent before the stop may still arrive after it. The back-end
> > +must consume and discard them, so they are not taken for the replies t=
o
> > +later requests.
> > +
> >   Message types
> >   -------------
> >
> >
>
